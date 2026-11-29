CREATE TABLE "billings" (
	"id" serial PRIMARY KEY NOT NULL,
	"bill_no" varchar(50),
	"reference_id" varchar(50),
	"status" varchar(20) DEFAULT 'PENDING',
	"date" timestamp DEFAULT now(),
	"patient_name" varchar(100) NOT NULL,
	"sex" varchar(10) NOT NULL,
	"age_years" integer,
	"age_months" integer,
	"age_days" integer,
	"age" text,
	"mobile_number" varchar(15),
	"father_husband_name" varchar(100),
	"hospital_name" varchar(150),
	"referred_by_dr" varchar(150),
	"crn" varchar(50),
	"ward" varchar(50),
	"bed" varchar(50),
	"ipd_no" varchar(50),
	"payment_details" jsonb,
	"hos_bill" varchar(50),
	"hos_pat_reg" varchar(50),
	"is_cancelled" boolean DEFAULT false,
	"cancel_remark" text,
	"cancelled_at" timestamp,
	"temp_test_column" varchar(50),
	"new_field" varchar(50),
	"blood_component_details" jsonb,
	"total_amount" numeric(12, 2),
	"user_id" integer DEFAULT null,
	"is_paid" boolean DEFAULT false NOT NULL,
	"payment_method" varchar(50) DEFAULT 'Cash',
	"created_at" timestamp DEFAULT now(),
	"updated_at" timestamp DEFAULT now(),
	CONSTRAINT "billings_reference_id_unique" UNIQUE("reference_id")
);
--> statement-breakpoint
CREATE TABLE "blood_categories" (
	"id" serial PRIMARY KEY NOT NULL,
	"category" varchar(100) NOT NULL,
	"cross_match" integer DEFAULT 0 NOT NULL,
	"rate" numeric(10, 2) NOT NULL,
	"is_available" boolean DEFAULT true,
	"created_at" timestamp DEFAULT now(),
	"updated_at" timestamp DEFAULT now()
);
--> statement-breakpoint
CREATE TABLE "blood_component_master" (
	"id" serial PRIMARY KEY NOT NULL,
	"component_name" varchar(100) NOT NULL,
	"description" varchar(255),
	"is_active" boolean DEFAULT true,
	"created_at" timestamp DEFAULT now(),
	"updated_at" timestamp DEFAULT now()
);
--> statement-breakpoint
CREATE TABLE "blood_group" (
	"id" serial PRIMARY KEY NOT NULL,
	"group_name" varchar(10),
	"created_at" timestamp DEFAULT now(),
	"updated_at" timestamp DEFAULT now()
);
--> statement-breakpoint
CREATE TABLE "blood_group_master" (
	"id" serial PRIMARY KEY NOT NULL,
	"group_name" varchar(10) NOT NULL,
	"is_active" boolean DEFAULT true,
	"created_at" timestamp DEFAULT now(),
	"updated_at" timestamp DEFAULT now(),
	CONSTRAINT "blood_group_master_group_name_unique" UNIQUE("group_name")
);
--> statement-breakpoint
CREATE TABLE "categories" (
	"id" serial PRIMARY KEY NOT NULL,
	"name" varchar(100),
	"created_at" timestamp DEFAULT now(),
	"updated_at" timestamp DEFAULT now()
);
--> statement-breakpoint
CREATE TABLE "counters" (
	"id" serial PRIMARY KEY NOT NULL,
	"counter_name" varchar(100) NOT NULL,
	"location" varchar(150) NOT NULL,
	"is_active" boolean DEFAULT true,
	"created_at" timestamp DEFAULT now(),
	"updated_at" timestamp DEFAULT now()
);
--> statement-breakpoint
CREATE TABLE "gst_percent" (
	"id" serial PRIMARY KEY NOT NULL,
	"percent" numeric(5, 2),
	"is_active" boolean DEFAULT true,
	"created_at" timestamp DEFAULT now(),
	"updated_at" timestamp DEFAULT now()
);
--> statement-breakpoint
CREATE TABLE "hospitals" (
	"id" serial PRIMARY KEY NOT NULL,
	"hospital_name" varchar(150) NOT NULL,
	"commission" numeric(5, 2) DEFAULT '0',
	"serial_no" integer NOT NULL,
	"is_active" boolean DEFAULT true,
	"created_at" timestamp DEFAULT now(),
	"updated_at" timestamp DEFAULT now()
);
--> statement-breakpoint
CREATE TABLE "users" (
	"id" serial PRIMARY KEY NOT NULL,
	"full_name" varchar(100) NOT NULL,
	"email" varchar(100) NOT NULL,
	"password" varchar(255) NOT NULL,
	"counter_location" varchar(100),
	"status" boolean DEFAULT true,
	"role" varchar(50),
	"created_at" timestamp DEFAULT now(),
	"updated_at" timestamp DEFAULT now(),
	CONSTRAINT "users_email_unique" UNIQUE("email")
);
--> statement-breakpoint
ALTER TABLE "billings" ADD CONSTRAINT "billings_user_id_users_id_fk" FOREIGN KEY ("user_id") REFERENCES "public"."users"("id") ON DELETE set null ON UPDATE no action;