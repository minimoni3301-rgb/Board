package com.green.board.board.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;


//Lombok Annotation
/*
@AllArgsConstructor  //모든 인자 생성자
@NoArgsConstructor   //기본생성자
@Getter              // Getter
@Setter              // Setter
@ToString			 // toString
*/


@Data     //@Getter + @Setter + @ToString + hashcode + equlas
@AllArgsConstructor
@NoArgsConstructor
public class BoardDto {
	 private String idx;
	 private String menu_id;
	 private String title;
	 private String content;
	 private String writer;
	 private String regdate;
     private int hit;
}