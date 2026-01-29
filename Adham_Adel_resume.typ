#set document(
  title: "Adham Adel's Resume",
  author: "Adham Adel Mohammed Abdo",
  keywords: ("Adham Adel", "Resume", "typst"),
  date: datetime.today(),
)


#show heading: it => [
  #set block(above: 10pt, below: 8pt)
  #it
]

#set page(
    paper: "a4",
    margin: (top: 0.4in, bottom: 0.4in, left: 0.4in, right: 0.4in),
    numbering: "1"
)

#set text(
    size: 10pt,
)

#set par(
    spacing: 10pt,
    first-line-indent: 0pt,
)



#show heading.where(level: 3): set text(size: 11pt)

#let def_section(title, content) = {
    line(length: 100%, stroke: 0.8pt)
    v(2pt)
    heading(level: 2)[#title]
    v(4pt)
    content
    v(8pt)
}

#let list-padding = 1.5em

#let def_project(name, date: none, content, tools: none) = {
    table(
        columns: (1fr, auto),
        stroke: none,
        [#text(weight: "bold")[#name]], [*#date*],
        pad(left: list-padding)[
         #text(weight: "bold")[Tools/libraries:] #text[#tools]
         ],
         v(6pt)
    )
    
    pad(left: list-padding)[
        #content
        
/*        #if tools != none {
            v(5pt)
            [#text(weight: "bold")[Tools/libraries:] #text[#tools]]
        } */
    ]
    
    v(12pt)
}

// ---------------------------------------------------------------
// Header with name and contact info
#text(size: 18pt, weight: "bold")[Adham Adel Mohammed Abdo] \ \
#align(left)[
    +20 1159698654 #h(13em)
    #link("mailto:adham.adel.mohammed@gmail.com")[adham.adel.mohammed0\@gmail.com] \
    #link("https://www.linkedin.com/in/adhamad0")[linkedin.com/in/adhamad0] #h(8.5em)
    #link("https://github.com/AdhamAD02")[github.com/AdhamAD02] \
    Egypt
    #v(8pt)
]


#def_section("SUMMARY", [
    Fresh Computer Science graduate from Cairo University specializing in Artificial Intelligence, with deep knowledge in deep learning, NLP, LLMs and Agentic AI. With hands-on experience in developing, optimizing, and deploying AI models and solutions.
])


#def_section("EXPERIENCE",[
    #table(
        columns: (1fr, auto),
        inset: 0pt,
        stroke: none,
        align: (left, right),
        [*AI Engineer - OBELISKY*],
        [*November 2025 -- Present*]
    )
    #pad(left: list-padding)[
        - Designing and developing a bilingual (Arabic–English) AI customer support chatbot for insurance services using a Retrieval Augmented Generation architecture.
        - Implementing multimodal interaction (text + voice) with full support for Modern Standard Arabic, English, and multiple Arabic dialects.
        - Building and integrating end-to-end Speech-to-Text, LLM reasoning, and Text-to-Speech pipelines to enable natural conversational experiences.
    ]
])


#def_section("EDUCATION", [
    #table(
        columns: (1fr, auto),
        inset: 0pt,
        stroke: none,
        align: (left, right),
        [Faculty of Computers and Artificial Intelligence, Cairo University],
        [*October 2021 -- June 2025*]
    )
    #pad(left: list-padding)[
        - Department of Artificial Intelligence (GPA: 3.4)
    ]
])




#def_section("PROJECTS", [


#def_project("mini-RAG",
    date: "October 2025 - Present",
    [
- Developing a robust, open-source Retrieval Augmented Generation (RAG) application that enables users to retrieve information and generate context-aware answers from proprietary or external document datasets. The architecture follows the MVC design pattern and incorporates decoupled components based on the Factory and Interface patterns to ensure high extensibility and maintain long-term code health.\ \

- Building an end-to-end data pipeline supporting document ingestion, parsing, text extraction, and chunking. The system integrates diverse LLM services for generating vector embeddings and producing final text answers based on retrieved context.
    ],
    tools: "fastAPI, Pydantic, MongoDB, Ollama, Docker, LangChain."
)



#def_project("LLM Fine-Tuning via Knowledge Distillation and PEFT",
    date: "july 2025 - August 2025",
    [
-  Developed a specialized, resource-efficient, Large Language Model by employing Knowledge Distillation. The project utilized a powerful model as a Teacher Model to generate high-quality training data for a smaller, affordable Student Model (Qwen 1.5B Instruct model). The objective was to satisfy a specific journalistic business requirement for precise tasks, including detail extraction and translation.\ \

- Implemented an efficient fine-tuning pipeline that defined the required output structure using Pydantic schemas to ensure predictable, structured JSON output. Applied Parameter-Efficient Fine-Tuning (PEFT), specifically the LORA, leveraging the Llama Factory framework to train the model, which reduced memory and computational costs compared to traditional fine-tuning.
    ],
    tools: "Python, PyTorch, Llama Factory, LORA, Pydantic, vLLM, Hugging-Face."
)





#def_project("GYMini - AI-Powered Gym Assistant (Graduation Project)",
    date: "October 2024 - June 2025",
    [
- Developed a Flutter mobile application for real-time exercise form correctness detection across 10 different exercises, implementing dual-approach error detection using MediaPipe for pose estimation and motion tracking alongside deep learning models for detecting complex errors in each repetition and providing immediate visual and audio feedback to users.\ \

- Integrated OpenAI CLIP model for automatic exercise type detection from live camera feed, then routing to specific custom deep learning models trained for each exercise type to identify form errors. \ \

- integrate an AI-powered chatbot for personalized fitness guidance, providing customized diet plans, exercise routines, and expert fitness advice tailored to individual user goals.\ \

- Developed comprehensive progress tracking system that monitors user performance over time, analyzes improvement patterns, and provides insights on goal achievement and training optimization.
    ],
    tools: "Flutter, Python, TensorFlow, MediaPipe, OpenCV, flask, Deepseek-API, MySQL, openai-CLIP."
)




#def_project("Multi-Object Tracking",
    date: "February 2025 - March 2025",
    [
- Developed a comprehensive multi-object tracking solution using YOLOv12 and DeepSORT algorithms. The project involved processing video surveillance data to detect and track human movement patterns across multiple camera sequences.\ \

- Implemented end-to-end pipeline including data preprocessing from MOT17 and surveillance datasets, converting bounding box annotations to YOLO format, and fine-tuning YOLOv12s model for human detection. Applied transfer learning techniques by freezing early layers and fine-tuning the final detection layers to optimize model performance for tracking scenarios. \ \

- Integrated DeepSORT tracking algorithm with the fine-tuned detection model to maintain consistent object identities across video frames, assigning unique IDs to each person and preserving their identity throughout the sequence.
    ],
    tools: "Python, PyTorch, Ultralytics YOLO, OpenCV, DeepSORT, Pandas, NumPy."
)


/* 
#def_project("DeepFake Image Classification",
    date: "December 2024",
    [
    - Implemented and fine-tuned deep learning models for deepfake image classification using a dataset of 10,000 real and synthetic images. The project involved evaluating transfer learning and fine-tuning strategies across multiple architectures, including VGG-16, DenseNet-121, MobileNet, Inception, ResNet-50 (with custom architectural modifications to enhance feature extraction) and Vision Transformers (ViT). \ \
    - Applied 3-fold cross-validation for robust performance evaluation and used Optuna for hyperparameter optimization, resulting in improved learning rates and classification accuracy. 
    ],
    tools: "Python, PyTorch, torchvision, ViT, Optuna, NumPy, Matplotlib."
)
*/
])

#def_section("SKILLS", [
    #text(size: 11pt)[*Technical skills & Tools:*]
    #pad(left: list-padding)[
        
        - #text(weight: "bold")[Domains:] Deep Learning, Computer Vision, NLP, LLMs, Agentic AI \
        - #text(weight: "bold")[Frameworks:] TensorFlow, Keras, PyTorch \
        - #text(weight: "bold")[Libraries/Tools:] NumPy, Pandas, Scikit-learn, Seaborn, Matplotlib, OpenCV, FastAPI, Pydantic, LangChain, vLLM \
        - #text(weight: "bold")[Programming Languages:] Python, C++, Java, SQL, JavaScript \
        - #text(weight: "bold")[Programming Concepts:] Data Structures, Algorithms, OOP \
        - #text(weight: "bold")[Version Control:] Git, GitHub, DVC \
        - #text(weight: "bold")[Other:] GNU/Linux, Bash Scripting
    ]

    ]
)

#def_section("LANGUAGES", [
    #grid(
        columns: (1fr, 1fr),
        gutter: 0pt,
        [• #text(weight: "bold")[English:] Upper Intermediate (B2)],
        align(left)[• #text(weight: "bold")[Arabic:] Native]
    )
])


#def_section("CERTIFICATES", [
    #pad(left: list-padding)[
        
        - #text(weight: "bold")[Machine Learning in Production-] coursera #h(1fr) *August 2024* \
        - #text(weight: "bold")[Neural Networks and Deep Learning-] coursera #h(1fr) *August 2024* \
        - #text(weight: "bold")[Unsupervised Learning, Recommenders, Reinforcement Learning-] coursera #h(1fr) *july 2024* \
        - #text(weight: "bold")[Advanced Learning Algorithms-] coursera #h(1fr) *May 2024* \
        - #text(weight: "bold")[Supervised Machine Learning: Regression and Classification-] coursera #h(1fr) *February 2024* \


    ]

    ]
)