import json
from pathlib import Path
from sys import argv
import tkinter as tk
from tkinter import messagebox, ttk
import clips


BASE_DIR = Path(__file__).parent
RULES_DIR = BASE_DIR / "rules"
RULES_PATH = [RULES_DIR / "header.clp"] + sorted(
    p for p in RULES_DIR.rglob("*.clp") if p.name != "header.clp"
)
RESOURCES_PATH = BASE_DIR / "resources" / f"questions.{argv[1] if len(argv) > 1 else 'en'}.json"


class ClipsGateway:
    def __init__(self, rule_files: list[Path]) -> None:
        self.env = clips.Environment()
        self.rule_files = rule_files
        self.history: list[tuple[str, list[str]]] = []
        self.reset()

    def reset(self) -> None:
        self.history.clear()
        self.env.clear()
        for path in self.rule_files:
            if not path.exists():
                raise FileNotFoundError(f"CLIPS rule file not found: {path}")
            self.env.load(str(path))
        self.env.reset()
        self.env.run()

    def current_verdict(self) -> str | None:
        fact = self._find_fact("verdict")
        return str(fact["code"]) if fact is not None else None

    def current_question(self) -> tuple[object, str, str, str, str, list[str]] | None:
        fact = self._find_fact("ui-question")
        if fact is None:
            return None

        q_id = str(fact["id"])
        attribute = str(fact["attribute"])
        try:
            mode = str(fact["selection-mode"])
        except KeyError:
            mode = "single"
        try:
            empty_value = str(fact["empty-value"])
        except KeyError:
            empty_value = "none"
        try:
            options = [str(opt) for opt in fact["options"]]
        except KeyError:
            options = []

        return fact, q_id, attribute, mode, empty_value, options

    def submit_answer(self, question_fact, attribute: str, values: str | list[str]) -> None:
        attr_sym = self._format_clips_symbol(attribute)
        raw_values = [values] if isinstance(values, str) else list(values)
        val_syms = [self._format_clips_symbol(v) for v in raw_values]

        self.history.append((attr_sym, val_syms))
        question_fact.retract()
        for val_sym in val_syms:
            self.env.assert_string(f"({attr_sym} {val_sym})")
        self.env.run()

    def go_back(self) -> None:
        if not self.history:
            return
        remaining = self.history[:-1]
        self.history = list(remaining)
        self.env.reset()
        for attr_sym, val_syms in remaining:
            for val_sym in val_syms:
                self.env.assert_string(f"({attr_sym} {val_sym})")
        self.env.run()

    def _format_clips_symbol(self, raw: str) -> str:
        cleaned = raw.strip()
        if not cleaned or any(ch.isspace() for ch in cleaned):
            raise ValueError(f"Invalid CLIPS symbol: {raw!r}")
        return cleaned

    def _find_fact(self, template_name: str):
        for fact in self.env.facts():
            if fact.template.name == template_name:
                return fact
        return None


class CanWeDate:
    def __init__(self, root: tk.Tk, gateway: ClipsGateway) -> None:
        self.root = root
        self.gateway = gateway
        self.resources_dir = RESOURCES_PATH.parent
        self.translations: dict[str, dict] = {}
        self.lang = argv[1] if len(argv) > 1 else "en"
        self.translationData: dict = {}
        self.load_translation()

        self.current_question_fact = None
        self.current_attribute = ""
        self.current_mode = "single"
        self.current_empty_value = "none"
        self.current_options: list[str] = []

        self.selected_value = tk.StringVar(value="")
        self.multi_vars: dict[str, tk.BooleanVar] = {}
        self.lang_buttons: dict[str, tk.Button] = {}
        self._wrappable: list[tk.Widget] = []

        self.root.geometry("740x620")
        self.root.minsize(600, 480)
        self.root.configure(bg="#F7F5F8")

        self._build_ui()
        self.render_state()

    def _ui(self, key: str, default: str) -> str:
        return self.translationData.get("ui", {}).get(key, default)

    def _build_ui(self) -> None:
        top = tk.Frame(self.root, bg="#D81B60", padx=18, pady=12)
        top.pack(side=tk.TOP, fill=tk.X)

        self.header_lbl = tk.Label(
            top, bg="#D81B60", fg="white", font=("Segoe UI", 16, "bold")
        )
        self.header_lbl.pack(side=tk.LEFT)

        lang_box = tk.Frame(top, bg="#D81B60")
        lang_box.pack(side=tk.RIGHT)

        self.lang_lbl = tk.Label(
            lang_box, bg="#D81B60", fg="white", font=("Segoe UI", 10, "bold")
        )
        self.lang_lbl.pack(side=tk.LEFT, padx=(0, 8))

        for code in sorted(self.translations):
            label = self.translations[code].get("language_name", code.upper())
            btn = tk.Button(
                lang_box,
                text=label,
                command=lambda c=code: self.switch_language(c),
                font=("Segoe UI", 9, "bold"),
                relief=tk.FLAT,
                bd=0,
                highlightthickness=0,
                padx=10,
                pady=4,
                cursor="hand2",
                activebackground="#AD1457",
                activeforeground="white",
            )
            btn.pack(side=tk.LEFT, padx=3)
            self.lang_buttons[code] = btn

        btn_frame = tk.Frame(self.root, bg="#F7F5F8", padx=20, pady=12)
        btn_frame.pack(side=tk.BOTTOM, fill=tk.X)

        self.back_btn = ttk.Button(btn_frame, command=self.go_back)
        self.back_btn.pack(side=tk.LEFT)

        self.restart_btn = ttk.Button(btn_frame, command=self.restart)
        self.restart_btn.pack(side=tk.LEFT, padx=8)

        self.next_btn = ttk.Button(btn_frame, command=self.submit_answer)
        self.next_btn.pack(side=tk.RIGHT)

        card_outer = tk.Frame(self.root, bg="white", bd=1, relief=tk.SOLID)
        card_outer.pack(side=tk.TOP, fill=tk.BOTH, expand=True, padx=20, pady=(16, 4))

        self.card_canvas = tk.Canvas(
            card_outer, bg="white", highlightthickness=0, bd=0
        )
        self.card_scroll = ttk.Scrollbar(
            card_outer, orient=tk.VERTICAL, command=self.card_canvas.yview
        )
        self.card_canvas.configure(yscrollcommand=self.card_scroll.set)
        self.card_canvas.pack(side=tk.LEFT, fill=tk.BOTH, expand=True)

        self.options_frame = tk.Frame(self.card_canvas, bg="white", padx=24, pady=20)
        self._card_window = self.card_canvas.create_window(
            (0, 0), window=self.options_frame, anchor="nw"
        )

        self.options_frame.bind("<Configure>", self._update_scroll)
        self.card_canvas.bind("<Configure>", self._on_canvas_resize)
        self.root.bind_all("<MouseWheel>", self._on_mousewheel)
        self.root.bind_all("<Button-4>", lambda _e: self._scroll_units(-1))
        self.root.bind_all("<Button-5>", lambda _e: self._scroll_units(1))

    def _on_canvas_resize(self, event) -> None:
        self.card_canvas.itemconfigure(self._card_window, width=event.width)
        wrap = max(320, event.width - 80)
        for widget in self._wrappable:
            if widget.winfo_exists():
                widget.config(wraplength=wrap)
        self._update_scroll()

    def _update_scroll(self, _event=None) -> None:
        bbox = self.card_canvas.bbox("all")
        if not bbox:
            return
        self.card_canvas.configure(scrollregion=bbox)
        if (bbox[3] - bbox[1]) > self.card_canvas.winfo_height():
            if not self.card_scroll.winfo_ismapped():
                self.card_scroll.pack(side=tk.RIGHT, fill=tk.Y)
        else:
            if self.card_scroll.winfo_ismapped():
                self.card_scroll.pack_forget()
            self.card_canvas.yview_moveto(0)

    def _on_mousewheel(self, event) -> None:
        if event.delta:
            self._scroll_units(int(-1 * (event.delta / 120)))

    def _scroll_units(self, units: int) -> None:
        bbox = self.card_canvas.bbox("all")
        if bbox and (bbox[3] - bbox[1]) > self.card_canvas.winfo_height():
            self.card_canvas.yview_scroll(units, "units")

    def _current_wrap(self) -> int:
        width = self.card_canvas.winfo_width()
        return max(320, (width if width > 100 else 660) - 80)

    def clear_options(self) -> None:
        for widget in self.options_frame.winfo_children():
            widget.destroy()
        self._wrappable.clear()
        self.card_canvas.yview_moveto(0)

    def _clear_active_question(self) -> None:
        self.current_question_fact = None
        self.current_attribute = ""
        self.current_mode = "single"
        self.current_empty_value = "none"
        self.current_options = []

    def render_state(self, keep_selection: bool = False) -> None:
        prev_single = self.selected_value.get() if keep_selection else ""
        prev_multi = (
            {k for k, v in self.multi_vars.items() if v.get()}
            if keep_selection
            else set()
        )

        self.root.title(self._ui("window_title", "Can We Date? — CLIPS Expert System"))
        self.header_lbl.config(text=self._ui("header_title", "Can We Date?"))
        self.lang_lbl.config(text=self._ui("language_label", "Language:"))

        for code, btn in self.lang_buttons.items():
            btn.config(
                bg="#880E4F" if code == self.lang else "#EC407A",
                fg="white",
            )

        self.back_btn.config(
            text=self._ui("back_button", "← Back"),
            state=tk.NORMAL if self.gateway.history else tk.DISABLED,
        )
        self.restart_btn.config(text=self._ui("restart_button", "Restart"))
        self.next_btn.config(text=self._ui("next_button", "Next"))

        self.clear_options()
        wrap = self._current_wrap()

        verdict_code = self.gateway.current_verdict()
        if verdict_code is not None:
            raw = self.translationData.get("verdicts", {}).get(verdict_code, verdict_code)
            text = raw.get("text", verdict_code) if isinstance(raw, dict) else str(raw)

            tk.Label(
                self.options_frame,
                text=self._ui("verdict_title", "Result").upper(),
                bg="#D81B60",
                fg="white",
                font=("Segoe UI", 10, "bold"),
                padx=12,
                pady=4,
            ).pack(pady=(32, 16))

            v_lbl = tk.Label(
                self.options_frame,
                text=text,
                bg="white",
                fg="#AD1457",
                font=("Segoe UI", 14, "bold"),
                wraplength=wrap,
                justify=tk.CENTER,
            )
            v_lbl.pack(pady=8)
            self._wrappable.append(v_lbl)

            self.next_btn.pack_forget()
            self._clear_active_question()
            self.root.update_idletasks()
            self._update_scroll()
            return

        if not self.next_btn.winfo_ismapped():
            self.next_btn.pack(side=tk.RIGHT)

        question = self.gateway.current_question()
        if question is None:
            lbl = tk.Label(
                self.options_frame,
                text="No active question or verdict found.",
                bg="white",
                fg="#212121",
                font=("Segoe UI", 12, "bold"),
                wraplength=wrap,
                justify=tk.LEFT,
            )
            lbl.pack(anchor=tk.W, pady=10)
            self._wrappable.append(lbl)
            self.next_btn.config(state=tk.DISABLED)
            self._clear_active_question()
            return

        q_fact, q_id, attribute, mode, empty_value, clp_options = question
        self.current_question_fact = q_fact
        self.current_attribute = attribute
        self.current_mode = mode
        self.current_empty_value = empty_value
        self.next_btn.config(state=tk.NORMAL)

        q_data = self.translationData.get("questions", {}).get(q_id)
        if not q_data:
            lbl = tk.Label(
                self.options_frame,
                text=f"Missing resource entry for: {q_id}",
                bg="white",
                fg="#212121",
                font=("Segoe UI", 12, "bold"),
                wraplength=wrap,
                justify=tk.LEFT,
            )
            lbl.pack(anchor=tk.W, pady=10)
            self._wrappable.append(lbl)
            return

        q_lbl = tk.Label(
            self.options_frame,
            text=q_data["text"],
            bg="white",
            fg="#212121",
            font=("Segoe UI", 13, "bold"),
            wraplength=wrap,
            justify=tk.LEFT,
        )
        q_lbl.pack(anchor=tk.W, pady=(0, 12))
        self._wrappable.append(q_lbl)

        options_map = q_data.get("options", {})
        option_keys = clp_options if clp_options else list(options_map.keys())
        self.current_options = option_keys

        if mode == "multi":
            hint = tk.Label(
                self.options_frame,
                text=self._ui(
                    "multi_hint",
                    "Select all that apply (leave empty if none apply):",
                ),
                bg="white",
                fg="#616161",
                font=("Segoe UI", 9, "italic"),
                wraplength=wrap,
                justify=tk.LEFT,
            )
            hint.pack(anchor=tk.W, pady=(0, 8))
            self._wrappable.append(hint)

            self.multi_vars = {}
            for key in option_keys:
                var = tk.BooleanVar(value=(key in prev_multi))
                self.multi_vars[key] = var
                cb = tk.Checkbutton(
                    self.options_frame,
                    text=options_map.get(key, key),
                    variable=var,
                    bg="white",
                    activebackground="#FCE4EC",
                    selectcolor="white",
                    font=("Segoe UI", 11),
                    wraplength=wrap,
                    justify=tk.LEFT,
                    anchor=tk.W,
                    padx=4,
                    pady=2,
                    cursor="hand2",
                )
                cb.pack(fill=tk.X, pady=2)
                self._wrappable.append(cb)
        else:
            self.selected_value.set(prev_single if prev_single in option_keys else "")
            for key in option_keys:
                rb = tk.Radiobutton(
                    self.options_frame,
                    text=options_map.get(key, key),
                    variable=self.selected_value,
                    value=key,
                    tristatevalue="__tristate__",
                    bg="white",
                    activebackground="#FCE4EC",
                    selectcolor="white",
                    font=("Segoe UI", 11),
                    wraplength=wrap,
                    justify=tk.LEFT,
                    anchor=tk.W,
                    padx=4,
                    pady=2,
                    cursor="hand2",
                )
                rb.pack(fill=tk.X, pady=2)
                self._wrappable.append(rb)

        self.root.update_idletasks()
        self._update_scroll()

    def submit_answer(self) -> None:
        if self.current_question_fact is None:
            return

        if self.current_mode == "multi":
            selected = [k for k, v in self.multi_vars.items() if v.get()]
            chosen = selected if selected else [self.current_empty_value]
        else:
            val = self.selected_value.get()
            if not val:
                messagebox.showwarning(
                    self._ui("window_title", "Selection required"),
                    self._ui("select_option_warning", "Please select an option."),
                )
                return
            chosen = [val]

        try:
            self.gateway.submit_answer(
                self.current_question_fact, self.current_attribute, chosen
            )
        except ValueError as exc:
            messagebox.showerror("Invalid value", str(exc))
            return

        self.render_state()

    def load_translation(self) -> None:
        self.translations.clear()
        for path in sorted(self.resources_dir.glob("questions.*.json")):
            lang_code = path.name.split(".")[1]
            with open(path, "r", encoding="utf-8") as file:
                self.translations[lang_code] = json.load(file)

        if RESOURCES_PATH.exists():
            with open(RESOURCES_PATH, "r", encoding="utf-8") as file:
                self.translations[self.lang] = json.load(file)

        if not self.translations:
            raise FileNotFoundError(f"No questions.*.json files found in {self.resources_dir}")

        if self.lang not in self.translations:
            self.lang = sorted(self.translations)[0]
        self.translationData = self.translations[self.lang]

    def switch_language(self, lang_code: str) -> None:
        if lang_code in self.translations and lang_code != self.lang:
            self.lang = lang_code
            self.translationData = self.translations[self.lang]
            self.render_state(keep_selection=True)

    def go_back(self) -> None:
        self.gateway.go_back()
        self.render_state()

    def restart(self) -> None:
        self.gateway.reset()
        self.render_state()


if __name__ == "__main__":
    root = tk.Tk()
    gateway = ClipsGateway(RULES_PATH)
    CanWeDate(root, gateway)
    root.mainloop()