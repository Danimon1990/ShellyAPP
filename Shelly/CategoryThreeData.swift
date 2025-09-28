//
//  CategoryThreeData.swift
//  Shelly
//
//  Created by Daniel Moreno on 12/3/24.
//
import Foundation

let categoryThreeSubcategoriesData: [Subcategory] = [
    Subcategory(name: "Contact Information", items: [
        
        ChecklistItem(name: "Name", type: .textfield),
        ChecklistItem(name: "Birth Date", type: .textfield),
        ChecklistItem(name: "Age", type: .textfield),
        ChecklistItem(name: "Couple's Name", type: .textfield),
        ChecklistItem(name: "Couple's Birth Date", type: .textfield),
        ChecklistItem(name: "Couple's Age", type: .textfield),
        ChecklistItem(name: "Email Address", type: .textfield),
        ChecklistItem(name: "Phone Number", type: .textfield),
        ChecklistItem(name: "Emergency Contact Name:", type: .textfield),
        ChecklistItem(name: "Emergency Contact Number:", type: .textfield)
    ]),
    Subcategory(name: "About You", items: [
        ChecklistItem(name: "Preferred Language(s)", type: .textfield),
        ChecklistItem(name: "Hobbies/Interests", type: .textfield),
        ChecklistItem(name: "Reason for starting therapy", type: .textfield),
        ChecklistItem(name: "Goals you want to accomplish in therapy", type: .textfield),
        ChecklistItem(name: "How do you currently cope with stress?", type: .textfield),
        ChecklistItem(name: "Religious or spiritual practices", type: .textfield)
    ]),
    Subcategory(name: "Current Living Situation", items: [
        ChecklistItem(name: "Who currently lives in your home (names and relationship)?", type: .textfield),
        ChecklistItem(name: "Currently in a significant romantic relationship?", type: .textfield),
        ChecklistItem(name: "Significant prior relationship (divorced, widowed, etc.)?", type: .textfield),
        ChecklistItem(name: "Names of children and ages", type: .textfield),
        ChecklistItem(name: "Are you the primary caretaker for any adults?", type: .textfield),
        ChecklistItem(name: "Do you have any pets?", type: .textfield),
        ChecklistItem(name: "How would you describe your current living situation (e.g. calm, chaotic, loving, etc.)?", type: .textfield)
    ]),
    Subcategory(name: "Family of Origin", items: [
        ChecklistItem(name: "Please describe your closest family relationships", type: .textfield),
        ChecklistItem(name: "Please describe any family relationships that are distant or in conflict", type: .textfield)
    ]),
    Subcategory(name: "Family Mental Health History", items: [
        ChecklistItem(name: "ADHD", type: .checkbox),
        ChecklistItem(name: "Alcohol abuse", type: .checkbox),
        ChecklistItem(name: "Anxiety", type: .checkbox),
        ChecklistItem(name: "Bipolar disorder", type: .checkbox),
        ChecklistItem(name: "Depression", type: .checkbox),
        ChecklistItem(name: "Drug abuse", type: .checkbox),
        ChecklistItem(name: "Eating disorder", type: .checkbox),
        ChecklistItem(name: "OCD", type: .checkbox),
        ChecklistItem(name: "Personality disorder", type: .checkbox),
        ChecklistItem(name: "PTSD", type: .checkbox),
        ChecklistItem(name: "Schizophrenia", type: .checkbox),
        ChecklistItem(name: "Suicide attempt", type: .checkbox),
        ChecklistItem(name: "Completed suicide", type: .checkbox),
        ChecklistItem(name: "Other", type: .textfield),
        ]),
    Subcategory(name: "History of Trauma Experienced by Your Family Or Origin", items: [
        ChecklistItem(name: "Community violence", type: .checkbox),
        ChecklistItem(name: "Alcohol abuse", type: .checkbox),
        ChecklistItem(name: "Death of a close family member", type: .checkbox),
        ChecklistItem(name: "Divorce/separation", type: .checkbox),
        ChecklistItem(name: "Domestic violence", type: .checkbox),
        ChecklistItem(name: "Family in prison/jail", type: .checkbox),
        ChecklistItem(name: "Family separation", type: .checkbox),
        ChecklistItem(name: "Frequent hospitalizations", type: .checkbox),
        ChecklistItem(name: "Food scarcity", type: .checkbox),
        ChecklistItem(name: "Health problems", type: .checkbox),
        ChecklistItem(name: "Home insecurity", type: .checkbox),
        ChecklistItem(name: "Immigration", type: .checkbox),
        ChecklistItem(name: "Military service", type: .checkbox),
        ChecklistItem(name: "Physical violence", type: .checkbox),
        ChecklistItem(name: "Poverty", type: .checkbox),
        ChecklistItem(name: "Pregnancy loss", type: .checkbox),
        ChecklistItem(name: "Racism", type: .checkbox),
        ChecklistItem(name: "Sexual abuse", type: .checkbox),
        ChecklistItem(name: "Substance use", type: .checkbox),
        ChecklistItem(name: "Unstable relationships", type: .checkbox),
        ChecklistItem(name: "War", type: .checkbox),
        ChecklistItem(name: "Other", type: .textfield)
        ]),
    Subcategory(name: "Mental Health Treatment History", items: [
        ChecklistItem(name: "Yes, I Have been in therapy before", type: .checkbox),
        ChecklistItem(name: "No, I Have not been in therapy before", type: .checkbox),
        ChecklistItem(name: "Reasons for previous therapy:", type: .textfield),
        ChecklistItem(name: "What did you like or dislike about your previous experience in therapy?", type: .textfield)
    ]),
    Subcategory(name: "Personal history of trauma:", items: [
        ChecklistItem(name: "Bullying", type: .checkbox),
        ChecklistItem(name: "Child abuse or neglect", type: .checkbox),
        ChecklistItem(name: "Community violence", type: .checkbox),
        ChecklistItem(name: "Death of a close family member", type: .checkbox),
        ChecklistItem(name: "Domestic violence", type: .checkbox),
        ChecklistItem(name: "Discrimination", type: .checkbox),
        ChecklistItem(name: "Divorce/separation of parents", type: .checkbox),
        ChecklistItem(name: "Frequent hospitalizations", type: .checkbox),
        ChecklistItem(name: "Food scarcity", type: .checkbox),
        ChecklistItem(name: "Health problems", type: .checkbox),
        ChecklistItem(name: "Home insecurity", type: .checkbox),
        ChecklistItem(name: "Immigration", type: .checkbox),
        ChecklistItem(name: "Military service", type: .checkbox),
        ChecklistItem(name: "Parent in prison/jail", type: .checkbox),
        ChecklistItem(name: "Poverty", type: .checkbox),
        ChecklistItem(name: "Pregnancy loss", type: .checkbox),
        ChecklistItem(name: "Racism", type: .checkbox),
        ChecklistItem(name: "Sexual abuse", type: .checkbox),
        ChecklistItem(name: "Substance use", type: .checkbox),
        ChecklistItem(name: "Unstable relationships", type: .checkbox),
        ChecklistItem(name: "War time experiences   ", type: .checkbox),
        ChecklistItem(name: "Other", type: .textfield)
        ]),
    Subcategory(name: "Medical History", items: [
        ChecklistItem(name: "Primary Care Physician (name and phone number):", type: .textfield),
        ChecklistItem(name: "Date of most recent physical exam:", type: .textfield),
        ChecklistItem(name: "Please list any current medications taken on a regular basis:", type: .textfield),
        ChecklistItem(name: "Please list any current medical problems (thyroid disorder, chronic pain, etc.):", type: .textfield),
        ChecklistItem(name: "Please list any significant medical history (cancer, accidents, surgeries, etc.):", type: .textfield),
        ChecklistItem(name: "Please list any accommodations needed (wheelchair access, etc.):", type: .textfield)
    ]),
    Subcategory(name: "Alcohol Use History", items: [
        ChecklistItem(name: "Prior", type: .checkbox),
        ChecklistItem(name: "Daily", type: .checkbox),
        ChecklistItem(name: "Weekly", type: .checkbox),
        ChecklistItem(name: "Monthly", type: .checkbox)
        ]),
    Subcategory(name: "Barbiturates Use History", items: [
        ChecklistItem(name: "Prior", type: .checkbox),
        ChecklistItem(name: "Daily", type: .checkbox),
        ChecklistItem(name: "Weekly", type: .checkbox),
        ChecklistItem(name: "Monthly", type: .checkbox)
        ]),
    Subcategory(name: "Benzodiazepines Use History", items: [
        ChecklistItem(name: "Prior", type: .checkbox),
        ChecklistItem(name: "Daily", type: .checkbox),
        ChecklistItem(name: "Weekly", type: .checkbox),
        ChecklistItem(name: "Monthly", type: .checkbox)
        ]),
    Subcategory(name: "Caffeine Use History", items: [
        ChecklistItem(name: "Prior", type: .checkbox),
        ChecklistItem(name: "Daily", type: .checkbox),
        ChecklistItem(name: "Weekly", type: .checkbox),
        ChecklistItem(name: "Monthly", type: .checkbox)
        ]),
    Subcategory(name: "Cigarettes Use History", items: [
        ChecklistItem(name: "Prior", type: .checkbox),
        ChecklistItem(name: "Daily", type: .checkbox),
        ChecklistItem(name: "Weekly", type: .checkbox),
        ChecklistItem(name: "Monthly", type: .checkbox)
        ]),
    Subcategory(name: "Cocaine Use History", items: [
        ChecklistItem(name: "Prior", type: .checkbox),
        ChecklistItem(name: "Daily", type: .checkbox),
        ChecklistItem(name: "Weekly", type: .checkbox),
        ChecklistItem(name: "Monthly", type: .checkbox)
        ]),
    Subcategory(name: "Ecstasy Use History", items: [
        ChecklistItem(name: "Prior", type: .checkbox),
        ChecklistItem(name: "Daily", type: .checkbox),
        ChecklistItem(name: "Weekly", type: .checkbox),
        ChecklistItem(name: "Monthly", type: .checkbox)
        ]),
    Subcategory(name: "Heroin Use History", items: [
        ChecklistItem(name: "Prior", type: .checkbox),
        ChecklistItem(name: "Daily", type: .checkbox),
        ChecklistItem(name: "Weekly", type: .checkbox),
        ChecklistItem(name: "Monthly", type: .checkbox)
        ]),
    Subcategory(name: "Marijuana Use History", items: [
        ChecklistItem(name: "Prior", type: .checkbox),
        ChecklistItem(name: "Daily", type: .checkbox),
        ChecklistItem(name: "Weekly", type: .checkbox),
        ChecklistItem(name: "Monthly", type: .checkbox)
        ]),
    Subcategory(name: "Methamphetamine Use History", items: [
        ChecklistItem(name: "Prior", type: .checkbox),
        ChecklistItem(name: "Daily", type: .checkbox),
        ChecklistItem(name: "Weekly", type: .checkbox),
        ChecklistItem(name: "Monthly", type: .checkbox)
        ]),
    Subcategory(name: "Opiates Use History", items: [
        ChecklistItem(name: "Prior", type: .checkbox),
        ChecklistItem(name: "Daily", type: .checkbox),
        ChecklistItem(name: "Weekly", type: .checkbox),
        ChecklistItem(name: "Monthly", type: .checkbox)
        ]),
    Subcategory(name: "PCP Use History", items: [
        ChecklistItem(name: "Prior", type: .checkbox),
        ChecklistItem(name: "Daily", type: .checkbox),
        ChecklistItem(name: "Weekly", type: .checkbox),
        ChecklistItem(name: "Monthly", type: .checkbox)
        ]),
    Subcategory(name: "Other", items: [
        ChecklistItem(name: "Substance", type: .textfield),
        ChecklistItem(name: "Prior", type: .checkbox),
        ChecklistItem(name: "Daily", type: .checkbox),
        ChecklistItem(name: "Weekly", type: .checkbox),
        ChecklistItem(name: "Monthly", type: .checkbox)
        ]),
    Subcategory(name: "Concerns or goals", items: [
        ChecklistItem(name: "related to substance use", type: .textfield)
        ]),
    Subcategory(name: "Legal History", items: [
        ChecklistItem(name: "Currently involved with any court proceedings:", type: .textfield),
        ChecklistItem(name: "Yes, I have been arrested", type: .checkbox),
        ChecklistItem(name: "No, I have not had previous arrests", type: .checkbox),
        ChecklistItem(name: "Yes, I Have been convicted of a misdemeanor or felony", type: .checkbox),
        ChecklistItem(name: "No, I do not have any previous misdemeanor or felony convictions", type: .checkbox),
        ChecklistItem(name: "If yes to either above, please describe charges and outcome:", type: .textfield),
        ChecklistItem(name: "Do you currently have an assigned probation officer and/or social worker for any reason?", type: .textfield),
        ChecklistItem(name: "Reason for working with probation officer or social worker:", type: .textfield),
        ChecklistItem(name: "Relevant information", type: .textfield)
    ]),
    ]
