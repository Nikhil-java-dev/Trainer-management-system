package hibernate_servlet_trainer_student_project.exception;

@SuppressWarnings("serial")
public class DataPersistenceException extends RuntimeException {
	
	public DataPersistenceException() {
		
	}
	
	public DataPersistenceException(String msg) {
		super(msg);
		
	}
	
	public DataPersistenceException(String msg, Throwable cause) {
		super(msg, cause);
		
	}


}
