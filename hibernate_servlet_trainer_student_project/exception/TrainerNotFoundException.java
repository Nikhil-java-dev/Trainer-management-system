package hibernate_servlet_trainer_student_project.exception;

@SuppressWarnings("serial")
public class TrainerNotFoundException extends RuntimeException {
	
	public TrainerNotFoundException() {
		
	}
	
	public TrainerNotFoundException(String msg) {
		super(msg);
		
	}
	
	public TrainerNotFoundException(String msg, Throwable cause) {
		super(msg, cause);
		
	}
}
