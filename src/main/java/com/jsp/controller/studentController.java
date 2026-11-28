package com.jsp.controller;

	import java.util.List;

	import org.springframework.beans.factory.annotation.Autowired;
	import org.springframework.stereotype.Controller;
	import org.springframework.ui.Model;
	import org.springframework.web.bind.annotation.ModelAttribute;
	import org.springframework.web.bind.annotation.PathVariable;
	import org.springframework.web.bind.annotation.PostMapping;
	import org.springframework.web.bind.annotation.RequestMapping;

	import com.jsp.entity.Student;

	import jakarta.persistence.EntityManager;
	import jakarta.persistence.EntityManagerFactory;
	import jakarta.persistence.EntityTransaction;
	import jakarta.persistence.Persistence;

	@Controller
	public class studentController {
		@Autowired
		  EntityManager em;
		  EntityManagerFactory emf=Persistence.createEntityManagerFactory("jsp");
		
		  @RequestMapping("/ins") 
		public String insert() {
			return "register";
		}
		  @PostMapping("/save")
		  public String save(Student student) {
			  EntityTransaction transaction=em.getTransaction();
			  transaction.begin();
			  em.persist(student);
			  transaction.commit();
			  return 
			  		  "redirect:/find";
		  }
		  @RequestMapping("/find")
		  public String fetch(Model model) {
			  EntityManager em=emf.createEntityManager();
			  //fetching data from database
			  List<Student>resultList=em.createQuery(" from Student  ",Student.class).getResultList();
//			  for(Student p:resultList) {
//				  System.out.println(p.getId());
//				  System.out.println(p.getName());
//				  System.out.println(p.getFees());
//				  System.out.println(p.getCourse());
//			  }
			  model.addAttribute("p", resultList);
			  //name of the view
			  return "display";
			  
			  
		  } @RequestMapping("edit/{id}")
		  public String edit(@PathVariable("id")int id,Model model){
			  EntityManager em=emf.createEntityManager();
			  Student student=em.find(Student.class, id);
			  model.addAttribute("p", student);
			return "edit";
			  
			  
		  }
		  @RequestMapping("/update")
		  public String update( Student edited) {
			  EntityManager em=emf.createEntityManager();
			  em.getTransaction().begin();
			  Student existing=em.find(Student.class, edited.getId());
			  existing.setName(edited.getName());
			  existing.setFees(edited.getFees());
			  existing.setCourse(edited.getCourse());
			  em.getTransaction().commit();
			  em.close();
			  return "redirect:/find";
			  
			  
		  }
		  @RequestMapping("delete/{id}")
		  public String delete(@PathVariable("id")int id,Model model){
			  EntityManager em=emf.createEntityManager();
			  EntityTransaction et=em.getTransaction();
			  et.begin();
			  
			  Student student=em.find(Student.class, id);
			  if(student!=null) {
				  em.remove(student);  
			  }
			  em.getTransaction().commit();
			  em.close();
			  
			 // model.addAttribute("p", product);
			return "redirect:/find";
		  
		  }  

	}



