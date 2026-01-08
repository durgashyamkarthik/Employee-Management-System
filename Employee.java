package com.vcube.dto;

public class Employee {
	private int empid;
	private String empname;
	private String empmail;
	private String empdis;
	private double empsal;

	public Employee() {
	}

	public int getempId() {
		return empid;
	}

	public void setempId(int empid) {
		this.empid = empid;
	}

	public String getempName() {
		return empname;
	}

	public void setempName(String empname) {
		this.empname = empname;
	}

	public String getempMail() {
		return empmail;
	}

	public void setempMail(String empmail) {
		this.empmail = empmail;
	}

	public String getempDis() {
		return empdis;
	}

	public void setempDis(String empdis) {
		this.empdis = empdis;
	}

	public double getempSal() {
		return empsal;
	}

	public void setempSal(double empsal) {
		this.empsal = empsal;
	}

	public Employee(int empid, String empname, String empmail, String empdis, double empsal) {
		this.empid = empid;
		this.empname = empname;
		this.empmail = empmail;
		this.empdis= empdis;
		this.empsal = empsal;
	}

	@Override
	public String toString() {
		return "Employee [id=" + empid + ", name=" + empname + ", empmailid=" + empmail + ", empdesignation="
				+ empdis + ",empsal=" + empsal + "]";
	}

}
