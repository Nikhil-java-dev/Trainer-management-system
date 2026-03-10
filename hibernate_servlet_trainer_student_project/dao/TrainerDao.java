package hibernate_servlet_trainer_student_project.dao;


import java.util.List;

import org.slf4j.Logger;

import hibernate_servlet_trainer_student_project.entity.Trainer;
import hibernate_servlet_trainer_student_project.exception.DataPersistenceException;
import hibernate_servlet_trainer_student_project.exception.InvalidTraineArgumentrException;
import hibernate_servlet_trainer_student_project.exception.TrainerNotFoundException;
import hibernate_servlet_trainer_student_project.util.EntityManagerUtil;
import hibernate_servlet_trainer_student_project.util.LoggerUtil;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.TypedQuery;

public class TrainerDao {
	
	private static final Logger log = LoggerUtil.getLogger(TrainerDao.class);
	
	public Trainer saveTrainer(Trainer trainer){
		if(trainer == null) {
			throw new InvalidTraineArgumentrException("Trainer not found! check your code!!!");
			
		}
		
		EntityManager em = EntityManagerUtil.getEntityManager();
		EntityTransaction et = null;
		
		try {
			
			et = em.getTransaction();
			et.begin();
//			trainer.forEach(em::persist);
			em.persist(trainer);
			et.commit();
			return trainer;
			
		} catch(Exception e) {
			log.error("Error while saving trainer");
			if (et != null && et.isActive()) {
				et.rollback();
			}
			throw new DataPersistenceException("Failed to save student due to database error", e);
			
		} finally {
			if(em != null && em.isOpen()) {
				em.close();
			}	
		}
	}
	
	
	/**
	 * Fetch All Trainers
	 * @return
	 */
	public List<Trainer> getAllTrainers(){
		
		EntityManager em = EntityManagerUtil.getEntityManager();
		
		try {
			
			String display = "SELECT s FROM Trainer s JOIN FETCH s.user";
		TypedQuery<Trainer> query = em.createQuery(display, Trainer.class);
			return query.getResultList();
			
		} catch (Exception e) {
			log.error("Error while fetching Trainer", e);
			throw new DataPersistenceException("Unable to fetch Trainer", e);
			
		} finally {
			if(em != null && em.isOpen()) {
				em.close();
			}
		}
	}
	
	/**
	 * 
	 * @param trainerId
	 * @return
	 */
	public boolean updateTrainerById(int trainerId) {
		if(trainerId < 1) {
			throw new InvalidTraineArgumentrException("Trainer Id should be valid");
		}
		
		EntityManager em = EntityManagerUtil.getEntityManager();
		EntityTransaction et = null;
		
		try {
			et = em.getTransaction();
			et.begin();
			Trainer trainer = em.find(Trainer.class, trainerId);
			if(trainer == null) {
				throw new TrainerNotFoundException("Trainer should not be null");
			}
				et.commit();
				return true;
				
		
		} catch (Exception e) {
			log.error("Error while updating Trainer", e);
			throw new DataPersistenceException("Unable to update Trainer", e);
			
		} finally {
			if(em != null && em.isOpen()) {
				em.close();
			}
		}
	}
	
	/**
	 * 
	 * @param trainerId
	 * @return
	 */
	public boolean deleteTrainerById(int trainerId) {
		if(trainerId < 1) {
			throw new InvalidTraineArgumentrException("Trainer Id should be valid");
		}
		
		EntityManager em = EntityManagerUtil.getEntityManager();
		EntityTransaction et = null;
		
		try {
			et = em.getTransaction();
			et.begin();
			Trainer trainer = em.find(Trainer.class, trainerId);
			if(trainer == null) {
				throw new TrainerNotFoundException("Trainer should not be null");
			}
			
			trainer.setUser(null);
			if(trainer.getStudents() != null) {
				trainer.getStudents().clear();
			}
			em.remove(trainer);
			et.commit();
			return true;
				
		
		} catch (Exception e) {
			log.error("Error while deleting Trainer", e);
			throw new DataPersistenceException("Unable to delete Trainer", e);
			
		} finally {
			if(em != null && em.isOpen()) {
				em.close();
			}
		}
	}
	
	/**
	 * 
	 * @param trainerId
	 * @return
	 */
public Trainer getTrainerById(int trainerId){
		
		EntityManager em = EntityManagerUtil.getEntityManager();
		
		try {
			
			String display = "SELECT s FROM Trainer s JOIN FETCH s.user WHERE s.id = ?1";
		TypedQuery<Trainer> query = em.createQuery(display, Trainer.class);
		query.setParameter(1, trainerId);
			return query.getSingleResult();
			
		} catch (Exception e) {
			log.error("Error while fetching Trainer", e);
			throw new DataPersistenceException("Unable to fetch Trainer", e);
			
		} finally {
			if(em != null && em.isOpen()) {
				em.close();
			}
		}
	}
}

