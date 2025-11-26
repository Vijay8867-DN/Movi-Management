package moviecrud.dao;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.Persistence;
import moviecrud.entity.Movie;

@Component
public class MovieDao {

		EntityManagerFactory factory = Persistence.createEntityManagerFactory("m17");
		EntityManager manager = factory.createEntityManager();
		EntityTransaction transfer = manager.getTransaction();
		
		
		public void save(Movie movie) {
			transfer.begin();
			manager.persist(movie);
			transfer.commit();
		}
		
		public List<Movie> getMovies(){
			return manager.createNativeQuery("select * from movie",Movie.class).getResultList();
		}
		
		public Movie findId(int id) {
			return manager.find(Movie.class, id);
		}
		
		public void delete(int id) {
			transfer.begin();
			manager.remove(findId(id));
			transfer.commit();
		}
		
		public void update(Movie movie) {
			transfer.begin();
			manager.merge(movie);
			transfer.commit();
		}
	}

