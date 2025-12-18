package com.codegnan.controller;

import java.util.List;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;


import com.codegnan.dto.PatientDto;
import com.codegnan.dto.VisitDto;
import com.codegnan.exceptions.InvalidPatientIdException;
import com.codegnan.service.PatientService;
import com.codegnan.service.VisitService;

import jakarta.validation.Valid;

@RestController
@RequestMapping("/patients")
@CrossOrigin
public class PatientController {
	
	private static final Logger log = LoggerFactory.getLogger(PatientController.class);

	private final PatientService patientService;
	private final VisitService visitService;
	public PatientController(PatientService patientService, VisitService visitService) {
		super();
		this.patientService = patientService;
		this.visitService = visitService;
	}
	
	@GetMapping
	public List<PatientDto>findAllPatients(){
		log.info("GET/patients");
		return patientService.findAllPatients();
	}
	
	@GetMapping("/{id}")
	public PatientDto getPatientById(@PathVariable Integer id) {
		log.info("Get/patients "+id);
		return patientService.findByPatientById(id);
	}
	
	@PostMapping
	public ResponseEntity<PatientDto>createPatient(@Valid @RequestBody PatientDto pdo){
		log.info("POST/patients");
		PatientDto saved=patientService.savePatient(pdo);
		log.debug("Patient Created with id ",saved.getPatientId());
		return ResponseEntity.status(HttpStatus.CREATED).body(saved);
	}
	
	@PutMapping("/{id}")
	public PatientDto updatePatient(@PathVariable Integer id,@Valid @RequestBody PatientDto pdo) {
		log.info("PUT/patients{}",id);
		if(pdo.getPatientId()==null||!id.equals(pdo.getPatientId())) {
			log.warn("Pateint Id mismatch: path={},body={}", id, pdo.getPatientId());
			throw new InvalidPatientIdException("Patient Id in path and body must Match");
		}
		
		return patientService.updatePatient(pdo);
	}
	
	@DeleteMapping("/{id}")
	public PatientDto deletePatient(@PathVariable Integer id) {
		log.info("Delete/patinets/{} " + id);
		return patientService.deletePatient(id);
	}
	
	@GetMapping("/{id}/visits")
	public List<VisitDto> getVisitsByPatient(@PathVariable Integer id) {
		log.info("Get/patients/{}/visits", id);
		return visitService.findVisitsByPatientId(id);
	}
	
	

}
