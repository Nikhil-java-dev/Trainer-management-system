package hibernate_servlet_trainer_student_project.controller;

import java.io.IOException;
import java.util.List;

import org.slf4j.Logger;

import hibernate_servlet_trainer_student_project.dao.TrainerDao;
import hibernate_servlet_trainer_student_project.entity.Trainer;
import hibernate_servlet_trainer_student_project.util.LoggerUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@SuppressWarnings("serial")
//@WebServlet("/viewAllTrainers")
public class DisplayAllTrainerServletController extends HttpServlet {
	
	private static final Logger log = LoggerUtil.getLogger(DisplayAllTrainerServletController.class);
	
	private final TrainerDao dao = new TrainerDao();
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        System.out.println(">>> ViewAllTrainersServlet called <<<");

        try {
            List<Trainer> trainers = dao.getAllTrainers();
            System.out.println("Trainer count = " + trainers.size());

            req.setAttribute("trainers", trainers);
            req.getRequestDispatcher("viewAllTrainers.jsp")
               .forward(req, resp);

        } catch (Exception e) {
            log.error("Error while loading trainers", e);
            req.setAttribute("error", "Unable to load trainers");
            req.getRequestDispatcher("error.jsp").forward(req, resp);
        }
    }
}
