package hibernate_servlet_trainer_student_project.controller;

import java.io.IOException;

import org.slf4j.Logger;

import hibernate_servlet_trainer_student_project.dao.TrainerDao;
import hibernate_servlet_trainer_student_project.entity.Trainer;
import hibernate_servlet_trainer_student_project.entity.User;
import hibernate_servlet_trainer_student_project.exception.DataPersistenceException;
import hibernate_servlet_trainer_student_project.exception.InvalidTraineArgumentrException;
import hibernate_servlet_trainer_student_project.util.LoggerUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@SuppressWarnings("serial")
@WebServlet("/saveTrainer")
public class SaveTrainerservletContainer extends HttpServlet {
	private static final Logger log = LoggerUtil.getLogger(SaveTrainerservletContainer.class);
	
	private final TrainerDao dao = new TrainerDao();
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		try {
			// read parameter
			
			String name = req.getParameter("name");
			String email = req.getParameter("email");
			String expStr = req.getParameter("experience");
			
			String username = req.getParameter("username");
			String password = req.getParameter("password");
		
		if(name.isEmpty() || email.isEmpty() || expStr.isEmpty() || username.isEmpty() || password.isEmpty()) {
			log.info("SaveTrainer failed: missing fields");
			req.setAttribute("error", "All fiels are required");
			req.getRequestDispatcher("addTrainer.jsp").forward(req, resp);
			return;	
		}
		
		int experience;
		try {
			experience = Integer.parseInt(expStr);
		}catch(NullPointerException e) {
			req.setAttribute("error", "experience must be a number");
			req.getRequestDispatcher("addTrainer.jsp").forward(req, resp);
			return;
		}
		
		Trainer trainer = new Trainer();
		trainer.setName(name.trim());
		trainer.setEmail(email.trim());
		trainer.setExperience(experience);
		
		User user = new User();
		user.setUsername(username);
		user.setPassword(password);
		user.setRole("TRAINER");
		
		trainer.setUser(user);
		user.setTrainer(trainer);
		
		dao.saveTrainer(trainer);
		log.info("Trainer saved successfully: {}", email);
		
			}catch(InvalidTraineArgumentrException e) {
				log.warn("Trainer not found", e);
		} catch(DataPersistenceException e) {
			log.warn("DB related error", e);
			
		} catch(Exception e) {
			log.error("log.error(Error while saving trainer", e);
			req.setAttribute("error", "Unable to save trainer. Please try again.");
			req.getRequestDispatcher("addTrainer.jsp").forward(req, resp);
		}
	}
}
