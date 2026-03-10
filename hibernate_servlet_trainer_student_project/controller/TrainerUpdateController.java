package hibernate_servlet_trainer_student_project.controller;

import java.io.IOException;

import org.slf4j.Logger;

import hibernate_servlet_trainer_student_project.dao.TrainerDao;
import hibernate_servlet_trainer_student_project.entity.Trainer;
import hibernate_servlet_trainer_student_project.entity.User;
import hibernate_servlet_trainer_student_project.util.LoggerUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@SuppressWarnings("serial")
@WebServlet("/trainer-update")
public class TrainerUpdateController extends HttpServlet{
	
	private static final Logger log = LoggerUtil.getLogger(TrainerUpdateController.class);
	
	private final TrainerDao dao = new TrainerDao();
	
	/**
	 * LOAD UPDATE PAGE
	 */
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		/*-----session validation------*/
		HttpSession session = req.getSession(false);
		if(session == null || session.getAttribute("userSession") == null) {
			HttpSession newSession = req.getSession(true);
			newSession.setAttribute("msg", "Session expired. Please login again.");
			resp.sendRedirect("user-login.jsp");
			return;
		}
		
		try {
			int id = Integer.parseInt(req.getParameter("id"));
			Trainer trainer = dao.getTrainerById(id);
			User user = new User();
			
			if(trainer == null) {
				req.setAttribute("msg", "Trainer not found");
				
				req.getRequestDispatcher("display-trainer.jsp").forward(req, resp);
				return;
			}
			
			req.setAttribute("trainer", trainer);
			req.getRequestDispatcher("trainer-updte.jsp").forward(req, resp);
			
		} catch(NumberFormatException e) {
			req.setAttribute("msg", "Invalid product id");
			req.getRequestDispatcher("display-trainer.jsp").forward(req, resp);
		}
	}

	/*------------UPDATE PRODUCT-------------*/
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		/*-----------session validation------------*/
		
		 HttpSession session = req.getSession(false);
	        if (session == null || session.getAttribute("userSession") == null) {
	        	
		        	HttpSession newSession = req.getSession(true);
		        newSession.setAttribute("msg", "Session expired. Please login again.");

	            resp.sendRedirect("user-login.jsp");
	            return;
	        }
	        
	        try {
	        	int id = Integer.parseInt(req.getParameter("id"));
	        	String name = req.getParameter("name"); 
	        	String email = req.getParameter("email");
	        	
		
	} catch(NullPointerException e) {
		
	}
	}
}

