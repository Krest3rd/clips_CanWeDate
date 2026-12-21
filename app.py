import json
from pathlib import Path
import tkinter as tk
from tkinter import messagebox
import clips
from sys import argv


BASE_DIR = Path(__file__).parent
RULES_DIR = BASE_DIR / "rules"
RULES_DIR = BASE_DIR / "rules"
RULES_PATH = [RULES_DIR / "header.clp"] + sorted(
    p for p in RULES_DIR.rglob("*.clp") if p.name != "header.clp"
)
RESOURCES_PATH = BASE_DIR / "resources" / f"questions.{argv[1] if len(argv) > 1 else 'en'}.json"


class ClipsGateway:
    def __init__(self, rule_files: list[Path]) -> None:
        self.env = clips.Environment()
        self.env
        self.rule_files = rule_files
        self.reset()

    def reset(self) -> None:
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

    def current_question(self) -> tuple[object, str, str] | None:
        fact = self._find_fact("ui-question")
        if fact is None:
            return None
        return fact, str(fact["id"]), str(fact["attribute"])

    def submit_answer(self, question_fact, attribute: str, value: str) -> None:
        attr_sym = self._format_clips_symbol(attribute)
        val_sym = self._format_clips_symbol(value)
        question_fact.retract()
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
        self.load_translation();

        self.root.title("Can We Date? — CLIPS Expert System")
        self.root.geometry("560x360")

        self.current_question_fact = None
        self.current_attribute = ""
        self.selected_value = tk.StringVar()

        self.title_label = tk.Label(
            root, text="", font=("Arial", 13, "bold"), wraplength=500, justify="left"
        )
        self.title_label.pack(pady=(24, 16), padx=24, anchor="w")

        self.options_frame = tk.Frame(root)
        self.options_frame.pack(fill="both", expand=True, padx=24, anchor="w")

        btn_frame = tk.Frame(root)
        btn_frame.pack(fill="x", pady=16, padx=24)

        tk.Button(btn_frame, text="Restart", command=self.restart).pack(side="left")
        tk.Button(btn_frame, text="Reload", command=self.reload).pack(side="left") # DEBUG ONLY: remove later
        self.next_btn = tk.Button(btn_frame, text="Next", command=self.submit_answer)
        self.next_btn.pack(side="right")

        self.render_state()

    def clear_options(self) -> None:
        for widget in self.options_frame.winfo_children():
            widget.destroy()
        self.selected_value.set("")

    def _clear_active_question(self) -> None:
        self.current_question_fact = None
        self.current_attribute = ""

    def render_state(self) -> None:
        self.clear_options()

        verdict_code = self.gateway.current_verdict()
        if verdict_code is not None:
            text = self.translationData["verdicts"].get(verdict_code, verdict_code)
            self.title_label.config(text="Result:")
            tk.Label(
                self.options_frame,
                text=text,
                font=("Arial", 14, "bold"),
                fg="#c2185b",
                wraplength=480,
                justify="left",
            ).pack(anchor="w", pady=10)
            self.next_btn.config(state="disabled")
            self._clear_active_question()
            return

        question = self.gateway.current_question()
        if question is None:
            self.title_label.config(text="No active question or verdict found.")
            self.next_btn.config(state="disabled")
            self._clear_active_question()
            return

        q_fact, q_id, attribute = question
        self.current_question_fact = q_fact
        self.current_attribute = attribute
        self.next_btn.config(state="normal")

        q_data = self.translationData["questions"].get(q_id)
        if not q_data:
            self.title_label.config(text=f"Missing resource entry for: {q_id}")
            return

        self.title_label.config(text=q_data["text"])

        for key, label in q_data["options"].items():
            tk.Radiobutton(
                self.options_frame,
                text=label,
                variable=self.selected_value,
                value=key,
                font=("Arial", 11),
                anchor="w",
                justify="left",
            ).pack(anchor="w", pady=4)

    def submit_answer(self) -> None:
        if self.current_question_fact is None:
            return

        chosen = self.selected_value.get()
        if not chosen:
            messagebox.showwarning("Selection required", "Please select an option.")
            return

        try:
            self.gateway.submit_answer(self.current_question_fact, self.current_attribute, chosen)
        except ValueError as exc:
            messagebox.showerror("Invalid value", str(exc))
            return

        self.render_state()

    def load_translation(self):
        with open(RESOURCES_PATH, "r", encoding="utf-8") as file:
            self.translationData = json.load(file)

    def reload(self):
        self.load_translation()
        self.restart()

    def restart(self) -> None:
        self.gateway.reset()
        self.render_state()


if __name__ == "__main__":
    root = tk.Tk()
    gateway = ClipsGateway(RULES_PATH)
    CanWeDate(root, gateway)
    root.mainloop()