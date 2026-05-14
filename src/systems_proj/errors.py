"""Error types for the systems-proj dynamic profiling pipeline."""


class PipelineError(RuntimeError):
  """Base class for recoverable pipeline failures."""


class ManifestError(PipelineError):
  """Raised when a benchmark manifest is missing or malformed."""


class PrerequisiteError(PipelineError):
  """Raised when a required external tool is unavailable."""


class CommandError(PipelineError):
  """Raised when an external command exits with a non-zero status."""

  def __init__(self, command: str, returncode: int, stderr: str = "",
               stdout: str = "") -> None:
    self.command = command
    self.returncode = returncode
    self.stderr = stderr
    self.stdout = stdout

    message = f"command failed with exit code {returncode}: {command}"
    if stderr.strip():
      message += f"\nstderr:\n{stderr.strip()}"
    if stdout.strip():
      message += f"\nstdout:\n{stdout.strip()}"
    super().__init__(message)

