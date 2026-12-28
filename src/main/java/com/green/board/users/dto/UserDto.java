package com.green.board.users.dto;


//dto는 select 한 내용을 베이스로 한다. 



public class UserDto {
	// fields
	private String userid;
	private String passwd;
	private String username;
	private String email;
	private int    upoint;
	private String userlevel;
	private String regdate; //자바에서는 날짜도 글자로 (날짜 계산 없이 화면에 날짜를 단순히 보여주기만 할때)
	// db에서 to_char를 해서 넘겨주면 깔끔한 형태로 받을 수 있고,
	// sysdate로 해서 java로 넘기더라도 문제없이 String으로 받을 수 있다. 
	
	
	
	//constructor
	public UserDto() {};
	public UserDto(String userid, String passwd, String username, String email, int upoint, String userlevel,
			String regdate) {
		this.userid = userid;
		this.passwd = passwd;
		this.username = username;
		this.email = email;
		this.upoint = upoint;
		this.userlevel = userlevel;
		this.regdate = regdate;
	}
	
	
	
	//getter/setter
	
	public String getUserid() {
		return userid;
	}
	public void setUserid(String userid) {
		this.userid = userid;
	}
	public String getPasswd() {
		return passwd;
	}
	public void setPasswd(String passwd) {
		this.passwd = passwd;
	}
	public String getUsername() {
		return username;
	}
	public void setUsername(String username) {
		this.username = username;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public int getUpoint() {
		return upoint;
	}
	public void setUpoint(int upoint) {
		this.upoint = upoint;
	}
	public String getUserlevel() {
		return userlevel;
	}
	public void setUserlevel(String userlevel) {
		this.userlevel = userlevel;
	}
	public String getRegdate() {
		return regdate;
	}
	public void setRegdate(String regdate) {
		this.regdate = regdate;
	}
	
	//tostring 
	@Override
	public String toString() {
		return "UserDto [userid=" + userid + ", passwd=" + passwd + ", username=" + username + ", email=" + email
				+ ", upoint=" + upoint + ", userlevel=" + userlevel + ", regdate=" + regdate + "]";
	}
	
	
	
	


	
	
	
	
	
	
	
	
	
	
}
