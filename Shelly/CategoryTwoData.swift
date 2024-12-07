//
//  CategoryTwoData.swift
//  Shelly
//
//  Created by Daniel Moreno on 12/3/24.
//

import Foundation

let categoryTwoSubcategoriesData: [Subcategory] = [
    Subcategory(name: "Problems/Symptoms:", items: [
        ChecklistItem(name: "Alcohol Use", type: .checkbox),
        ChecklistItem(name: "Appetite (increased)", type: .checkbox),
        ChecklistItem(name: "Attention", type: .checkbox),
        ChecklistItem(name: "Childhood experiences", type: .checkbox),
        ChecklistItem(name: "Communication", type: .checkbox),
        ChecklistItem(name: "Concentration", type: .checkbox),
        ChecklistItem(name: "Dating", type: .checkbox),
        ChecklistItem(name: "Drug Use", type: .checkbox),
        ChecklistItem(name: "Energy", type: .checkbox),
        ChecklistItem(name: "Family conflict", type: .checkbox),
        ChecklistItem(name: "Fearfulness", type: .checkbox),
        ChecklistItem(name: "Friends/Social life", type: .checkbox),
        ChecklistItem(name: "Health", type: .checkbox),
        ChecklistItem(name: "Identity", type: .checkbox),
        ChecklistItem(name: "Loneliness", type: .checkbox),
        ChecklistItem(name: "Motivation", type: .checkbox),
        ChecklistItem(name: "Organization", type: .checkbox),
        ChecklistItem(name: "Overwhelm", type: .checkbox),
        ChecklistItem(name: "Parenting", type: .checkbox),
        ChecklistItem(name: "Self-image", type: .checkbox),
        ChecklistItem(name: "Relationships (partner/spouse)", type: .checkbox),
        ChecklistItem(name: "Relationships (other)", type: .checkbox),
        ChecklistItem(name: "Sadness", type: .checkbox),
        ChecklistItem(name: "School", type: .checkbox),
        ChecklistItem(name: "Self harm/Intent to harm", type: .checkbox),
        ChecklistItem(name: "Sexuality", type: .checkbox),
        ChecklistItem(name: "Sleep", type: .checkbox),
        ChecklistItem(name: "Social support", type: .checkbox),
        ChecklistItem(name: "Substance use", type: .checkbox),
        ChecklistItem(name: "Symptoms management", type: .checkbox),
        ChecklistItem(name: "Thinking", type: .checkbox),
        ChecklistItem(name: "Time Management", type: .checkbox),
        ChecklistItem(name: "Trauma", type: .checkbox),
        ChecklistItem(name: "Worry", type: .checkbox),
        ChecklistItem(name: "Work", type: .checkbox),
        ChecklistItem(name: "Other", type: .textfield)
    ]),
    Subcategory(name: "Treatment Goal #1", items: [
        ChecklistItem(name: "Made progress in the following areas:", type: .textfield),
        ChecklistItem(name: "Continues to experience impairment in:", type: .textfield),
        ChecklistItem(name: "Met goal as written. Will continue with other goals in treatment plan", type: .checkbox),
        ChecklistItem(name: "Met goal as written. Will continue treatment focus with a revised goal.", type: .checkbox),
        ChecklistItem(name: "Met goal as written and treatment is concluded.", type: .checkbox),
        ChecklistItem(name: "Made some progress toward goal but goal is not met. It is clinically beneficial to continue as written.", type: .checkbox),
        ChecklistItem(name: "Did not make progress toward goal. New goal created to better address needs.", type: .checkbox),
        ChecklistItem(name: "Did not make progress toward goal but it is clinically beneficial to continue as written.", type: .checkbox)
    ]),
    Subcategory(name: "Treatment Goal #2", items: [
        ChecklistItem(name: "Made progress in the following areas:", type: .textfield),
        ChecklistItem(name: "Continues to experience impairment in:", type: .textfield),
        ChecklistItem(name: "Met goal as written. Will continue with other goals in treatment plan", type: .checkbox),
        ChecklistItem(name: "Met goal as written. Will continue treatment focus with a revised goal.", type: .checkbox),
        ChecklistItem(name: "Met goal as written and treatment is concluded.", type: .checkbox),
        ChecklistItem(name: "Made some progress toward goal but goal is not met. It is clinically beneficial to continue as written.", type: .checkbox),
        ChecklistItem(name: "Did not make progress toward goal. New goal created to better address needs.", type: .checkbox),
        ChecklistItem(name: "Did not make progress toward goal but it is clinically beneficial to continue as written.", type: .checkbox)
    ]),
    Subcategory(name: "Medical Necessity", items: [
        
        ChecklistItem(name: "Reduce symptoms related to mental health diagnosis", type: .checkbox),
        ChecklistItem(name: "Prevent de-compensation related to a mental health diagnosis", type: .checkbox),
        ChecklistItem(name: "Stabilize symptoms related to mental health diagnosis", type: .checkbox),
        ChecklistItem(name: "Manage symptoms related to chronic mental health symptoms", type: .checkbox),
        ChecklistItem(name: "Prevent need for a higher level of care to treat mental health diagnosis", type: .checkbox),
        ChecklistItem(name: "Did not make progress toward goal but it is clinically beneficial to continue as written.", type: .checkbox)
    ]),
    Subcategory(name: "Client Participation", items: [
        
        ChecklistItem(name: "Communicate with spouse/partner/family", type: .checkbox),
        ChecklistItem(name: "Complete rating scales", type: .checkbox),
        ChecklistItem(name: "Journaling", type: .checkbox),
        ChecklistItem(name: "Practice skills learned in session", type: .checkbox),
        ChecklistItem(name: "Reflect on therapy sessions", type: .checkbox),
        ChecklistItem(name: "Review progress made", type: .checkbox),
        ChecklistItem(name: "Seek support when needed", type: .checkbox),
        ChecklistItem(name: "Share concerns, thoughts, feelings about therapy", type: .checkbox),
        ChecklistItem(name: "Track and monitor symptoms", type: .checkbox)
    ]),
    Subcategory(name: "Strengths/Resources", items: [
        
        ChecklistItem(name: "Comfortable expressing feelings and emotions", type: .checkbox),
        ChecklistItem(name: "Community support/involvement", type: .checkbox),
        ChecklistItem(name: "Engages in hobbies/interests", type: .checkbox),
        ChecklistItem(name: "History of positive interactions with other providers/treatment", type: .checkbox),
        ChecklistItem(name: "Motivated for therapy", type: .checkbox),
        ChecklistItem(name: "Pet owner", type: .checkbox),
        ChecklistItem(name: "Spiritual or religious beliefs", type: .checkbox),
        ChecklistItem(name: "Spiritual or religious beliefs", type: .checkbox),
        ChecklistItem(name: "Other", type: .textfield)
        
    ]),
    Subcategory(name: "Potential Barriers", items: [
        
        ChecklistItem(name: "Financial difficulties", type: .checkbox),
        ChecklistItem(name: "History of psychiatric hospitalizations", type: .checkbox),
        ChecklistItem(name: "Interaction with legal system", type: .checkbox),
        ChecklistItem(name: "Lack of social support", type: .checkbox),
        ChecklistItem(name: "Limited access to healthcare", type: .checkbox),
        ChecklistItem(name: "Physical health concerns", type: .checkbox),
        ChecklistItem(name: "Transportation", type: .checkbox),
        ChecklistItem(name: "Unstable living situation", type: .checkbox),
        ChecklistItem(name: "Other", type: .textfield)
    ]),
    Subcategory(name: "Frequency of Treatment:", items: [
        
        ChecklistItem(name: "Weekly", type: .checkbox),
        ChecklistItem(name: "2x/week", type: .checkbox),
        ChecklistItem(name: "Every other week", type: .checkbox),
        ChecklistItem(name: "Monthly", type: .checkbox),
        ChecklistItem(name: "Other", type: .textfield)
    ]),
    Subcategory(name: "Modality of Treatment:", items: [
        
        ChecklistItem(name: "Individual therapy", type: .checkbox),
        ChecklistItem(name: "Couples therapy", type: .checkbox),
        ChecklistItem(name: "Family therapy", type: .checkbox),
        ChecklistItem(name: "Group therapy", type: .checkbox),
        ChecklistItem(name: "Other", type: .textfield)
    ]),
    Subcategory(name: "Therapeutic interventions based on:", items: [
        
        ChecklistItem(name: "Acceptance and Commitment Therapy (ACT)", type: .checkbox),
        ChecklistItem(name: "Biofeedback", type: .checkbox),
        ChecklistItem(name: "Brainspotting", type: .checkbox),
        ChecklistItem(name: "Cognitive Behavioral Therapy (CBT)", type: .checkbox),
        ChecklistItem(name: "Dialectical-Behavior Therapy (DBT)", type: .checkbox),
        ChecklistItem(name: "Eye Movement Desensitization & Reprocessing (EMDR)", type: .checkbox),
        ChecklistItem(name: "Exposure and response prevention", type: .checkbox),
        ChecklistItem(name: "Hypnosis", type: .checkbox),
        ChecklistItem(name: "Internal Family Systems (IFS)", type: .checkbox),
        ChecklistItem(name: "Mindfulness Based Stress Reduction (MBSR)", type: .checkbox),
        ChecklistItem(name: "Solution-Focused Brief Therapy", type: .checkbox),
        ChecklistItem(name: "Somatic therapy", type: .checkbox)
    ]),
    Subcategory(name: "Other treatment interventions:", items: [
        
        ChecklistItem(name: "Art projects", type: .checkbox),
        ChecklistItem(name: "Creative expression", type: .checkbox),
        ChecklistItem(name: "Genogram/exploring family history", type: .checkbox),
        ChecklistItem(name: "Gratitude work", type: .checkbox),
        ChecklistItem(name: "Grief work", type: .checkbox),
        ChecklistItem(name: "Guided imagery", type: .checkbox),
        ChecklistItem(name: "Identify impact of history and traumatic experiences", type: .checkbox),
        ChecklistItem(name: "Movement", type: .checkbox),
        ChecklistItem(name: "Psychoeducation", type: .checkbox),
        ChecklistItem(name: "Role play", type: .checkbox)
    ]),
    Subcategory(name: "Practice and teach skills for:", items: [
        
        ChecklistItem(name: "Autonomic regulation", type: .checkbox),
        ChecklistItem(name: "Anger management", type: .checkbox),
        ChecklistItem(name: "Building and using a support system", type: .checkbox),
        ChecklistItem(name: "Communication", type: .checkbox),
        ChecklistItem(name: "Cognitive restructuring", type: .checkbox),
        ChecklistItem(name: "Conflict resolution", type: .checkbox),
        ChecklistItem(name: "Coregulation", type: .checkbox),
        ChecklistItem(name: "Decision clarification", type: .checkbox),
        ChecklistItem(name: "Distress tolerance", type: .checkbox),
        ChecklistItem(name: "Emotional regulation", type: .checkbox),
        ChecklistItem(name: "Empathy and attunement", type: .checkbox),
        ChecklistItem(name: "Expressing emotions", type: .checkbox),
        ChecklistItem(name: "Frustration tolerance", type: .checkbox),
        ChecklistItem(name: "Interrupting negative patterns", type: .checkbox),
        ChecklistItem(name: "Making transitions", type: .checkbox),
        ChecklistItem(name: "Managing boundaries", type: .checkbox),
        ChecklistItem(name: "Mindfulness", type: .checkbox),
        ChecklistItem(name: "Organization/time management", type: .checkbox),
        ChecklistItem(name: "Problem-solving", type: .checkbox),
        ChecklistItem(name: "Recognizing and communicating needs and wants", type: .checkbox),
        ChecklistItem(name: "Recognizing and reacting to triggers", type: .checkbox),
        ChecklistItem(name: "Recognizing and responding to social cues", type: .checkbox),
        ChecklistItem(name: "Reducing impulsivity", type: .checkbox),
        ChecklistItem(name: "Reinforcing positive thoughts/behaviors", type: .checkbox),
        ChecklistItem(name: "Self-care", type: .checkbox),
        ChecklistItem(name: "Sensory regulation", type: .checkbox),
        ChecklistItem(name: "Sleep hygiene/routine", type: .checkbox),
        ChecklistItem(name: "Stress management", type: .checkbox)
    ]),
    Subcategory(name: "Expected time to achieve goals or next review of treatment plan:", items: [
        ChecklistItem(name: "3 months", type: .checkbox),
        ChecklistItem(name: "6 months", type: .checkbox),
        ChecklistItem(name: "9 months", type: .checkbox),
        ChecklistItem(name: "12 months", type: .checkbox)
    ]),
    Subcategory(name: "Coordination of Care with", items: [
        ChecklistItem(name: "Nutritionist/Dietician", type: .checkbox),
        ChecklistItem(name: "Other therapist", type: .checkbox),
        ChecklistItem(name: "Parent/Guardian", type: .checkbox),
        ChecklistItem(name: "Partner/Spouse", type: .checkbox),
        ChecklistItem(name: "PCP/Physician", type: .checkbox),
        ChecklistItem(name: "Psychiatrist", type: .checkbox),
        ChecklistItem(name: "Teacher", type: .checkbox),
        ChecklistItem(name: "Client declines", type: .checkbox),
        ChecklistItem(name: "Other", type: .textfield)
    ]),
    Subcategory(name: "In Session Notes", items: [
        ChecklistItem(name: "Client Quote/Insights:", type: .textfield),
        ChecklistItem(name: "Session Takeaways:", type: .textfield),
        ChecklistItem(name: "In Session Notes:", type: .textfield)
    ]),
    Subcategory(name: "Plan:", items: [
        ChecklistItem(name: "Continue with regularly scheduled session time.", type: .checkbox),
        ChecklistItem(name: "Next session scheduled for:", type: .textfield),
        ChecklistItem(name: "Client will practice skills from today’s session.", type: .checkbox),
        ChecklistItem(name: "Client will complete homework:", type: .textfield),
        ChecklistItem(name: "Resources/Recommendations:", type: .textfield),
        ChecklistItem(name: "General Follow-up:", type: .textfield)
    ])
]
