package hibernate_servlet_trainer_student_project.exception;

@SuppressWarnings("serial")
public class InvalidTraineArgumentrException extends RuntimeException {
	
	public InvalidTraineArgumentrException() {
		
	}
	
	public InvalidTraineArgumentrException(String msg) {
		super(msg);
		
	}
	
	public InvalidTraineArgumentrException(String msg, Throwable cause) {
		super(msg, cause);
		
	}
}
