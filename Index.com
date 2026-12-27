
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>My IGCSE Study Hub</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@500;600;700&family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<style>
:root{
  --cream:#FAF6F2;--paper:#fffdfb;--pink:#F5D9E2;--rose:#D99CA9;
  --brown:#5A4A42;--deep:#73584F;--muted:#9C8178;
  --line:#eadbd5;--green:#78977c;--shadow:0 8px 28px #73584f12;
}
*{box-sizing:border-box}
body{margin:0;background:var(--cream);color:var(--brown);font-family:Poppins,sans-serif}
button,input,select,textarea{font:inherit;color:inherit}
button{cursor:pointer}
header{padding:24px 5%;background:linear-gradient(120deg,#f5d9e2,#faf6f2);border-bottom:1px solid var(--line)}
.topline{display:flex;justify-content:space-between;align-items:center;gap:12px;flex-wrap:wrap}
.brand{font-family:"Cormorant Garamond",serif;font-size:36px;font-weight:700}
.brand span{color:#b77c8b}
#clock{font-size:12px;color:var(--muted);text-align:right}
header p{margin:4px 0 0;font-size:12px;color:var(--muted)}
nav{display:flex;gap:8px;overflow-x:auto;padding:14px 5%;background:#fffaf7;border-bottom:1px solid var(--line)}
nav button{border:0;background:transparent;padding:10px 15px;border-radius:20px;white-space:nowrap;font-size:12px}
nav button.active{background:var(--deep);color:white}
main{max-width:1100px;margin:25px auto;padding:0 18px 60px}
.page{display:none}.page.active{display:block}
h1,h2,h3{font-family:"Cormorant Garamond",serif}
h1{font-size:34px;margin:0 0 5px}
h2{font-size:27px;margin:0 0 12px}
h3{font-size:22px;margin:0 0 8px}
.subtle{font-size:12px;color:var(--muted)}
.grid{display:grid;grid-template-columns:repeat(auto-fit,minmax(210px,1fr));gap:14px}
.card{background:var(--paper);border:1px solid var(--line);border-radius:18px;padding:18px;box-shadow:var(--shadow);margin-bottom:15px}
.stat{font-family:"Cormorant Garamond",serif;font-size:34px;font-weight:700}
.statlabel{font-size:11px;color:var(--muted)}
.progress{height:8px;background:#f0e5e1;border-radius:20px;overflow:hidden;margin:10px 0}
.progress span{display:block;height:100%;background:linear-gradient(90deg,#d99ca9,#9c6c79);border-radius:20px}
button.primary{background:var(--deep);color:white;border:0;border-radius:12px;padding:11px 16px}
button.secondary{background:#f8e8ed;border:1px solid #efd4dd;border-radius:12px;padding:10px 14px}
button.small{font-size:11px;padding:7px 10px;border-radius:9px}
button.danger{background:#fff0ee;color:#a45b54;border:1px solid #f1d4d0}
input,select,textarea{width:100%;padding:11px;border:1px solid var(--line);background:#fff;border-radius:11px;outline:none}
input:focus,select:focus,textarea:focus{border-color:var(--rose)}
label{display:block;font-size:11px;color:var(--muted);margin:10px 0 5px}
.row{display:flex;gap:9px;align-items:center;flex-wrap:wrap}
.row>*{flex:1}
.task{display:flex;gap:10px;align-items:flex-start;padding:12px 0;border-bottom:1px solid #f1e8e4}
.task:last-child{border:0}
.task input{width:auto;margin-top:4px}
.task.done .taskname{text-decoration:line-through;color:#a99992}
.pill{display:inline-block;padding:4px 9px;border-radius:20px;background:#f8e8ed;font-size:10px;color:#986a77}
.chapter{border:1px solid var(--line);border-radius:13px;padding:13px;margin:9px 0;background:#fff}
.chapterhead{display:flex;justify-content:space-between;gap:8px;align-items:center}
.chapterhead strong{font-size:13px}
.chapter-actions{display:flex;gap:5px;flex-wrap:wrap}
.chapter small{color:var(--muted);font-size:10px}
#timerDisplay{font-family:"Cormorant Garamond",serif;font-size:66px;text-align:center;margin:15px 0}
.timer-ring{width:230px;height:230px;border-radius:50%;border:8px solid #f2dce2;margin:15px auto;display:flex;flex-direction:column;justify-content:center;align-items:center;background:#fffaf8}
.timer-ring small{color:var(--muted)}
.notice{background:#fff5f7;border-left:3px solid var(--rose);padding:12px;border-radius:8px;font-size:11px;line-height:1.7}
.empty{font-size:12px;color:var(--muted);padding:12px 0}
footer{text-align:center;color:var(--muted);font-size:10px;padding:25px}
@media(max-width:600px){
 .brand{font-size:30px}header{padding:20px 5%}
 .timer-ring{width:205px;height:205px}
 .stat{font-size:29px}
}
</style>
</head>
<body>
<header>
 <div class="topline">
  <div>
   <div class="brand">My <span>Study Hub</span> ♡</div>
   <p>A little progress every day adds up.</p>
  </div>
  <div id="clock">Loading Nigerian time...</div>
 </div>
</header>

<nav>
 <button class="active" data-page="dashboard">Home</button>
 <button data-page="planner">Daily planner</button>
 <button data-page="syllabus">My syllabus</button>
 <button data-page="timer">Study timer</button>
 <button data-page="settings">Settings</button>
</nav>

<main>
<section class="page active" id="dashboard">
 <h1>Welcome back ♡</h1>
 <p class="subtle" id="todayLine"></p>
 <div class="grid" style="margin-top:18px">
  <div class="card">
   <div class="stat" id="streak">0 ✨</div>
   <div class="statlabel">Current study streak</div>
   <p class="subtle" id="streakNote">Every new study day counts.</p>
  </div>
  <div class="card">
   <div class="stat" id="completedCount">0</div>
   <div class="statlabel">Tasks completed today</div>
  </div>
  <div class="card">
   <div class="stat" id="totalCount">0%</div>
   <div class="statlabel">Overall syllabus progress</div>
   <div class="progress"><span id="overallBar" style="width:0%"></span></div>
  </div>
 </div>
 <div class="card">
  <h2>Today's plan</h2>
  <div id="todayTasks"></div>
  <button class="secondary small" onclick="showPage('planner')">Open my planner →</button>
 </div>
 <div class="card">
  <h2>A little reminder</h2>
  <p class="subtle">You don't have to finish everything in one day. Focus on understanding, practise recalling what you learn, and give yourself room to improve.</p>
 </div>
</section>

<section class="page" id="planner">
 <h1>Daily planner</h1>
 <p class="subtle">Choose what you're studying, when you're doing it, and how you'll learn it.</p>
 <div class="card">
  <h2>Add a study task</h2>
  <label>Subject</label><select id="pSubject"></select>
  <label>Chapter or topic</label><select id="pChapter"></select>
  <label>Subtopic (optional)</label><select id="pSubtopic"></select>
  <div class="row">
   <div><label>Date</label><input id="pDate" type="date"></div>
   <div><label>Start time</label><input id="pTime" type="time" value="09:00"></div>
  </div>
  <div class="row">
   <div><label>Study method</label>
    <select id="pMethod">
     <option>Video lesson</option><option>Read notes</option>
     <option>Active recall</option><option>PMT practice</option>
     <option>Past paper</option><option>Revision</option>
     <option>Teach it aloud</option>
    </select>
   </div>
   <div><label>Duration</label>
    <select id="pDuration">
     <option value="30">30 minutes</option><option value="60" selected>1 hour</option>
     <option value="90">1 hour 30 minutes</option><option value="120">2 hours</option>
    </select>
   </div>
  </div>
  <label>Notes (optional)</label><textarea id="pNotes" rows="2" placeholder="What do you want to remember?"></textarea>
  <br><br><button class="primary" onclick="addTask()">Add to my planner</button>
 </div>
 <div class="card">
  <div class="row">
   <h2 style="flex:2">My tasks</h2>
   <input style="max-width:175px" type="date" id="filterDate" onchange="renderTasks()">
  </div>
  <div id="taskList"></div>
 </div>
</section>

<section class="page" id="syllabus">
 <h1>My syllabus</h1>
 <p class="subtle">Your subject outlines are already here. Edit them to match your teacher's chapter order.</p>
 <div class="card">
  <label>Choose a subject</label><select id="sSubject" onchange="renderSyllabus()"></select>
  <div class="row" style="margin-top:12px">
   <div><span class="pill" id="subjectCode"></span></div>
   <div style="text-align:right"><button class="secondary small" onclick="addChapter()">+ Add chapter</button></div>
  </div>
  <div id="chapterList"></div>
  <p class="subtle">Use the edit buttons to rename or remove topics. You can also add subtopics to any chapter.</p>
 </div>
 <div class="card">
  <h2>Find PMT resources</h2>
  <p class="subtle">Choose a chapter above, then use its PMT search link to look for matching revision resources.</p>
  <div id="pmtArea" class="empty">Select a subject and chapter.</div>
 </div>
</section>

<section class="page" id="timer">
 <h1>Study timer</h1>
 <p class="subtle">A focused session, followed by a proper break.</p>
 <div class="card" style="text-align:center">
  <div class="row">
   <button class="secondary" onclick="setTimerMode('study')">Study session</button>
   <button class="secondary" onclick="setTimerMode('break')">Break time</button>
  </div>
  <div class="timer-ring">
   <small id="timerMode">STUDY SESSION</small>
   <div id="timerDisplay">60:00</div>
   <small id="timerStatus">Ready when you are</small>
  </div>
  <div class="row">
   <div><label>Minutes</label><input id="timerMinutes" type="number" min="1" max="180" value="60"></div>
   <div style="display:flex;align-items:end"><button class="secondary" style="width:100%" onclick="applyTimer()">Set time</button></div>
  </div>
  <div class="row" style="justify-content:center;margin-top:14px">
   <button class="primary" onclick="startTimer()">Start</button>
   <button class="secondary" onclick="pauseTimer()">Pause</button>
   <button class="secondary" onclick="resetTimer()">Reset</button>
  </div>
 </div>
 <div class="card">
  <h2>Study reminders</h2>
  <p class="subtle">Allow notifications if you'd like a reminder while this page is open.</p>
  <label>Reminder message</label><input id="reminderText" value="Time for your study session!">
  <label>Remind me at</label><input type="datetime-local" id="reminderAt">
  <br><br><button class="primary" onclick="scheduleReminder()">Set reminder</button>
  <button class="secondary" onclick="requestNotifications()">Allow notifications</button>
  <p class="subtle" id="reminderStatus"></p>
  <div class="notice">Important: GitHub Pages by itself cannot reliably send scheduled notifications after the website has been closed. Reminders can work while the page is open. If you close the page, the browser may pause its timer. A true background push reminder needs a separate push-notification service.</div>
 </div>
</section>

<section class="page" id="settings">
 <h1>Settings</h1>
 <div class="card">
  <h2>Your study preferences</h2>
  <p class="subtle">Your progress is saved in this browser on this device.</p>
  <button class="secondary" onclick="exportData()">Export my study data</button>
  <label>Import a previous backup</label><input type="file" id="importFile" accept=".json" onchange="importData(event)">
  <p class="subtle">Export a backup before clearing your browser data or changing devices.</p>
 </div>
 <div class="card">
  <h2>Reset options</h2>
  <p class="subtle">Resetting removes saved progress from this browser.</p>
  <button class="danger small" onclick="resetProgress()">Reset all saved data</button>
 </div>
</section>
</main>
<footer>Made for steady progress, not perfection ♡</footer>

<script>
const KEY="igcse_study_hub_v6";
const initialSubjects={
 physics:{name:"Physics",code:"0625",chapters:[
  "1. Motion, forces and energy","2. Thermal physics","3. Waves","4. Electricity and magnetism","5. Nuclear physics","6. Space physics","7. Experimental techniques and investigations"
 ]},
 chemistry:{name:"Chemistry",code:"0620",chapters:[
  "1. States of matter","2. Atoms, elements and compounds","3. Stoichiometry","4. Electrochemistry","5. Chemical energetics","6. Chemical reactions","7. Acids, bases and salts","8. The Periodic Table","9. Metals","10. Chemistry of the environment","11. Organic chemistry","12. Experimental techniques and chemical analysis"
 ]},
 biology:{name:"Biology",code:"0610",chapters:[
  "1. Characteristics and classification of living organisms","2. Organisation of the organism","3. Movement into and out of cells","4. Biological molecules","5. Enzymes","6. Plant nutrition","7. Human nutrition","8. Transport in plants","9. Transport in animals","10. Diseases and immunity","11. Gas exchange in humans","12. Respiration","13. Excretion in humans","14. Coordination and response","15. Drugs","16. Reproduction","17. Inheritance","18. Variation and selection","19. Organisms and their environment","20. Human influences on ecosystems","21. Biotechnology and genetic modification"
 ]},
 geography:{name:"Geography",code:"0460",chapters:[
  "1. Population dynamics","2. Migration","3. Settlement","4. Earth's natural systems","5. The natural environment: rivers","6. The natural environment: coasts","7. Weather, climate and natural vegetation","8. Development","9. Economic activities","10. Environmental risks and management","11. Human interactions with the environment"
 ]},
 economics:{name:"Economics",code:"0455",chapters:[
  "1. The basic economic problem","2. The allocation of resources","3. Microeconomic decision makers","4. Government and the macroeconomy","5. Economic development","6. International trade and globalisation"
 ]},
 maths:{name:"Mathematics Extended",code:"0580",chapters:[
  "1. Number","2. Algebra and graphs","3. Coordinate geometry","4. Geometry","5. Mensuration","6. Trigonometry","7. Transformations and vectors","8. Probability","9. Statistics","10. Functions","11. Sets and sequences"
 ]},
 english:{name:"English Language",code:"IGCSE",chapters:[
  "1. Reading skills","2. Writer's effects and language analysis","3. Summary writing","4. Directed writing","5. Descriptive writing","6. Narrative writing","7. Editing and accuracy"
 ]}
};
// A few examples of selectable subtopics. Add or edit these to match your class syllabus.
const subtopicSeeds={
 physics:{
  "1. Motion, forces and energy":["1.1 Physical quantities and measurement","1.2 Motion","1.3 Mass and weight","1.4 Density","1.5 Forces","1.6 Momentum","1.7 Energy, work and power","1.8 Pressure"],
  "2. Thermal physics":["2.1 States of matter","2.2 Particle model","2.3 Thermal properties","2.4 Transfer of thermal energy"],
  "3. Waves":["3.1 General wave properties","3.2 Light","3.3 Sound"],
  "4. Electricity and magnetism":["4.1 Simple phenomena of magnetism","4.2 Electrical quantities","4.3 Electric circuits","4.4 Electromagnetic effects"]
 },
 biology:{
  "2. Organisation of the organism":["2.1 Cell structure","2.2 Levels of organisation","2.3 Size of specimens"],
  "3. Movement into and out of cells":["3.1 Diffusion","3.2 Osmosis","3.3 Active transport"],
  "4. Biological molecules":["4.1 Biological molecules","4.2 Food tests"],
  "5. Enzymes":["5.1 Enzyme action","5.2 Factors affecting enzyme activity"]
 },
 chemistry:{
  "1. States of matter":["1.1 Solids, liquids and gases","1.2 Changes of state","1.3 Diffusion"],
  "2. Atoms, elements and compounds":["2.1 Elements, compounds and mixtures","2.2 Atomic structure","2.3 Isotopes","2.4 Ions and ionic bonding","2.5 Covalent bonding","2.6 Metallic bonding"],
  "3. Stoichiometry":["3.1 Formulae","3.2 Equations","3.3 Relative masses","3.4 The mole"]
 },
 economics:{
  "2. The allocation of resources":["2.1 The role of markets","2.2 Demand","2.3 Supply","2.4 Price determination","2.5 Price changes","2.6 Price elasticity of demand","2.7 Price elasticity of supply","2.8 Market economic system","2.9 Market failure","2.10 Mixed and planned economies"]
 }
};

function freshData(){
 const subjects=JSON.parse(JSON.stringify(initialSubjects));
 Object.keys(subjects).forEach(id=>{
  subjects[id].chapters=subjects[id].chapters.map((name,i)=>({
   id:id+"_"+i,name,subtopics:(subtopicSeeds[id]&&subtopicSeeds[id][name]||[]).map((s,j)=>({id:id+"_"+i+"_s"+j,name:s}))
  }));
 });
 return {subjects,tasks:[],studyDays:[],completedIds:[]};
}
let data;
try{data=JSON.parse(localStorage.getItem(KEY))||freshData()}catch(e){data=freshData()}
function save(){localStorage.setItem(KEY,JSON.stringify(data))}
function today(){return new Intl.DateTimeFormat("en-CA",{timeZone:"Africa/Lagos",year:"numeric",month:"2-digit",day:"2-digit"}).format(new Date())}
function escapeHTML(s){return String(s??"").replace(/[&<>"']/g,c=>({"&":"&amp;","<":"&lt;",">":"&gt;",'"':"&quot;","'":"&#39;"}[c]))}
function subjectIds(){return Object.keys(data.subjects)}
function getSubject(id){return data.subjects[id]}
function showPage(id){
 document.querySelectorAll(".page").forEach(p=>p.classList.toggle("active",p.id===id));
 document.querySelectorAll("nav button").forEach(b=>b.classList.toggle("active",b.dataset.page===id));
 if(id==="dashboard")renderDashboard();
 if(id==="planner")renderTasks();
 if(id==="syllabus")renderSyllabus();
}
document.querySelectorAll("nav button").forEach(b=>b.addEventListener("click",()=>showPage(b.dataset.page)));

function updateClock(){
 const now=new Date();
 document.getElementById("clock").textContent=new Intl.DateTimeFormat("en-NG",{timeZone:"Africa/Lagos",weekday:"short",day:"numeric",month:"short",year:"numeric",hour:"2-digit",minute:"2-digit",second:"2-digit",hour12:true}).format(now)+" WAT";
 document.getElementById("todayLine").textContent=new Intl.DateTimeFormat("en-NG",{timeZone:"Africa/Lagos",weekday:"long",day:"numeric",month:"long",year:"numeric"}).format(now);
}
setInterval(updateClock,1000);updateClock();

function fillSubjectSelect(id){
 const el=document.getElementById(id);
 el.innerHTML=subjectIds().map(s=>`<option value="${s}">${escapeHTML(data.subjects[s].name)}</option>`).join("");
}
fillSubjectSelect("pSubject");fillSubjectSelect("sSubject");
document.getElementById("pDate").value=today();
document.getElementById("filterDate").value=today();

function updatePlannerChapters(){
 const sid=document.getElementById("pSubject").value,s=getSubject(sid);
 document.getElementById("pChapter").innerHTML=s.chapters.map(c=>`<option value="${c.id}">${escapeHTML(c.name)}</option>`).join("");
 updatePlannerSubtopics();
}
function updatePlannerSubtopics(){
 const sid=document.getElementById("pSubject").value,cid=document.getElementById("pChapter").value;
 const c=getSubject(sid).chapters.find(x=>x.id===cid);
 const el=document.getElementById("pSubtopic");
 el.innerHTML='<option value="">Whole chapter</option>'+(c?c.subtopics.map(s=>`<option value="${s.id}">${escapeHTML(s.name)}</option>`).join(""):"");
}
document.getElementById("pSubject").addEventListener("change",updatePlannerChapters);
document.getElementById("pChapter").addEventListener("change",updatePlannerSubtopics);
updatePlannerChapters();

function addTask(){
 const sid=document.getElementById("pSubject").value,cid=document.getElementById("pChapter").value;
 const c=getSubject(sid).chapters.find(x=>x.id===cid);
 const sub=c.subtopics.find(x=>x.id===document.getElementById("pSubtopic").value);
 const task={
  id:"task_"+Date.now()+"_"+Math.random().toString(36).slice(2,7),
  subject:sid,chapter:cid,chapterName:c.name,subtopic:sub?sub.name:"",
  date:document.getElementById("pDate").value,time:document.getElementById("pTime").value,
  method:document.getElementById("pMethod").value,
  duration:Number(document.getElementById("pDuration").value),
  notes:document.getElementById("pNotes").value,done:false
 };
 if(!task.date){alert("Please choose a date.");return}
 data.tasks.push(task);save();document.getElementById("pNotes").value="";renderTasks();renderDashboard();
}
function taskTitle(t){return escapeHTML(t.subtopic||t.chapterName)}
function renderTasks(){
 const date=document.getElementById("filterDate").value||today();
 const tasks=data.tasks.filter(t=>t.date===date).sort((a,b)=>(a.time||"").localeCompare(b.time||""));
 const el=document.getElementById("taskList");
 if(!tasks.length){el.innerHTML='<div class="empty">No tasks planned for this date yet.</div>';return}
 el.innerHTML=tasks.map(t=>`
 <div class="task ${t.done?"done":""}">
  <input type="checkbox" ${t.done?"checked":""} onchange="toggleTask('${t.id}',this.checked)">
  <div style="flex:1">
   <div class="taskname"><strong>${taskTitle(t)}</strong></div>
   <div class="subtle">${escapeHTML(getSubject(t.subject)?.name||t.subject)} · ${escapeHTML(t.time)} · ${t.duration} min</div>
   <div class="subtle">${escapeHTML(t.method)} ${t.notes?"· "+escapeHTML(t.notes):""}</div>
  </div>
  <button class="secondary small" onclick="deleteTask('${t.id}')">Delete</button>
 </div>`).join("");
}
function toggleTask(id,done){
 const t=data.tasks.find(x=>x.id===id);if(!t)return;
 t.done=done;
 if(done&&!data.studyDays.includes(today()))data.studyDays.push(today());
 save();renderTasks();renderDashboard();
}
function deleteTask(id){data.tasks=data.tasks.filter(t=>t.id!==id);save();renderTasks();renderDashboard()}

function renderDashboard(){
 const todays=data.tasks.filter(t=>t.date===today());
 document.getElementById("completedCount").textContent=todays.filter(t=>t.done).length;
 document.getElementById("todayTasks").innerHTML=todays.length?todays.map(t=>`
  <div class="task ${t.done?"done":""}">
   <input type="checkbox" ${t.done?"checked":""} onchange="toggleTask('${t.id}',this.checked)">
   <div><div class="taskname"><strong>${taskTitle(t)}</strong></div><div class="subtle">${escapeHTML(getSubject(t.subject)?.name||t.subject)} · ${escapeHTML(t.time)} · ${escapeHTML(t.method)}</div></div>
  </div>`).join(""):'<div class="empty">Nothing planned for today. You can add a task in your planner.</div>';
 const all=data.tasks.length,done=data.tasks.filter(t=>t.done).length;
 const pct=all?Math.round(done/all*100):0;
 document.getElementById("totalCount").textContent=pct+"%";
 document.getElementById("overallBar").style.width=pct+"%";
 const days=[...new Set(data.studyDays)].sort();
 let streak=0,check=new Date(today()+"T12:00:00");
 const daySet=new Set(days);
 while(daySet.has(dateString(check))){streak++;check.setDate(check.getDate()-1)}
 document.getElementById("streak").textContent=streak+" ✨";
 document.getElementById("streakNote").textContent=streak? "Lovely consistency. Keep going at your own pace.":"Your next study day can start a new streak.";
}
function dateString(d){return d.getFullYear()+"-"+String(d.getMonth()+1).padStart(2,"0")+"-"+String(d.getDate()).padStart(2,"0")}

function renderSyllabus(){
 const sid=document.getElementById("sSubject").value,s=getSubject(sid);
 if(!s)return;
 document.getElementById("subjectCode").textContent="Cambridge code: "+s.code;
 document.getElementById("chapterList").innerHTML=s.chapters.map(c=>`
  <div class="chapter">
   <div class="chapterhead">
    <strong>${escapeHTML(c.name)}</strong>
    <div class="chapter-actions">
     <button class="secondary small" onclick="renameChapter('${c.id}')">Edit</button>
     <button class="secondary small" onclick="addSubtopic('${c.id}')">+ Subtopic</button>
     <button class="danger small" onclick="removeChapter('${c.id}')">×</button>
    </div>
   </div>
   ${c.subtopics.length?c.subtopics.map(st=>`
    <div class="row" style="padding:7px 0 0 10px">
     <small style="flex:1">${escapeHTML(st.name)}</small>
     <button class="secondary small" onclick="renameSubtopic('${c.id}','${st.id}')">Edit</button>
     <button class="danger small" onclick="removeSubtopic('${c.id}','${st.id}')">×</button>
    </div>`).join(""):'<small>No subtopics added. You can study this as one whole chapter.</small>'}
    <div style="margin-top:10px"><a href="${pmtUrl(s.name,c.name)}" target="_blank" rel="noopener" class="subtle">Find this topic on PMT ↗</a></div>
  </div>`).join("");
 const first=s.chapters[0];
 document.getElementById("pmtArea").innerHTML=first?`<a target="_blank" rel="noopener" href="${pmtUrl(s.name,first.name)}">Search PMT for ${escapeHTML(first.name)} ↗</a>`:"No chapters yet.";
}
function pmtUrl(subject,chapter){
 return "https://www.google.com/search?q="+encodeURIComponent("site:physicsandmathstutor.com "+subject+" IGCSE "+chapter+" revision");
}
function addChapter(){
 const sid=document.getElementById("sSubject").value,name=prompt("Enter the chapter or topic name:");
 if(!name||!name.trim())return;
 getSubject(sid).chapters.push({id:"ch_"+Date.now(),name:name.trim(),subtopics:[]});save();renderSyllabus();updatePlannerChapters();
}
function renameChapter(id){
 const s=getSubject(document.getElementById("sSubject").value),c=s.chapters.find(x=>x.id===id);
 const n=prompt("Edit chapter name:",c.name);if(n&&n.trim()){c.name=n.trim();save();renderSyllabus();updatePlannerChapters()}
}
function removeChapter(id){
 if(!confirm("Remove this chapter from your syllabus? Existing planner tasks will remain."))return;
 const s=getSubject(document.getElementById("sSubject").value);s.chapters=s.chapters.filter(c=>c.id!==id);save();renderSyllabus();updatePlannerChapters();
}
function addSubtopic(id){
 const s=getSubject(document.getElementById("sSubject").value),c=s.chapters.find(x=>x.id===id);
 const n=prompt("Enter a subtopic name:");if(n&&n.trim()){c.subtopics.push({id:"sub_"+Date.now(),name:n.trim()});save();renderSyllabus();updatePlannerChapters()}
}
function renameSubtopic(cid,sid){
 const s=getSubject(document.getElementById("sSubject").value),c=s.chapters.find(x=>x.id===cid),st=c.subtopics.find(x=>x.id===sid);
 const n=prompt("Edit subtopic:",st.name);if(n&&n.trim()){st.name=n.trim();save();renderSyllabus();updatePlannerChapters()}
}
function removeSubtopic(cid,sid){
 const s=getSubject(document.getElementById("sSubject").value),c=s.chapters.find(x=>x.id===cid);
 c.subtopics=c.subtopics.filter(x=>x.id!==sid);save();renderSyllabus();updatePlannerChapters();
}

let timerMode="study",remaining=3600,timerInterval=null;
function setTimerMode(mode){
 timerMode=mode;document.getElementById("timerMode").textContent=mode==="study"?"STUDY SESSION":"BREAK TIME";
 document.getElementById("timerMinutes").value=mode==="study"?60:10;
 applyTimer();
}
function drawTimer(){
 const m=Math.floor(remaining/60),s=remaining%60;
 document.getElementById("timerDisplay").textContent=String(m).padStart(2,"0")+":"+String(s).padStart(2,"0");
}
function applyTimer(){pauseTimer();remaining=Math.max(1,Number(document.getElementById("timerMinutes").value)||1)*60;drawTimer();document.getElementById("timerStatus").textContent="Ready when you are"}
function startTimer(){
 if(timerInterval)return;
 document.getElementById("timerStatus").textContent="You're doing great. Stay focused.";
 timerInterval=setInterval(()=>{
  remaining--;drawTimer();
  if(remaining<=0){pauseTimer();document.getElementById("timerStatus").textContent="Session complete! Take a little break ♡";notify("Your timer is finished!")}
 },1000);
}
function pauseTimer(){if(timerInterval){clearInterval(timerInterval);timerInterval=null}document.getElementById("timerStatus").textContent="Paused"}
function resetTimer(){pauseTimer();applyTimer();document.getElementById("timerStatus").textContent="Ready when you are"}
drawTimer();

async function requestNotifications(){
 if(!("Notification" in window)){document.getElementById("reminderStatus").textContent="This browser does not support notifications.";return}
 const p=await Notification.requestPermission();
 document.getElementById("reminderStatus").textContent=p==="granted"?"Notifications are enabled for this browser.":"Notifications were not enabled.";
}
function notify(message){
 if("Notification" in window&&Notification.permission==="granted"&&document.visibilityState==="visible")new Notification("My Study Hub",{body:message});
 else alert(message);
}
function scheduleReminder(){
 const value=document.getElementById("reminderAt").value;
 if(!value){alert("Choose a reminder date and time first.");return}
 const delay=new Date(value).getTime()-Date.now();
 if(delay<=0){alert("Please choose a future time.");return}
 if(delay>2147480000){alert("Please choose a reminder within about 24 days.");return}
 const msg=document.getElementById("reminderText").value||"Time to study!";
 document.getElementById("reminderStatus").textContent="Reminder set while this page remains open.";
 setTimeout(()=>notify(msg),delay);
}

function exportData(){
 const blob=new Blob([JSON.stringify(data,null,2)],{type:"application/json"});
 const url=URL.createObjectURL(blob),a=document.createElement("a");
 a.href=url;a.download="my-igcse-study-hub-backup.json";a.click();URL.revokeObjectURL(url);
}
function importData(event){
 const file=event.target.files[0];if(!file)return;
 const reader=new FileReader();
 reader.onload=()=>{
  try{
   const imported=JSON.parse(reader.result);
   if(!imported.subjects||!imported.tasks)throw new Error("Invalid backup");
   data=imported;save();location.reload();
  }catch(e){alert("That backup file could not be read.")}
 };
 reader.readAsText(file);
}
function resetProgress(){
 if(!confirm("Are you sure? This will remove your saved subjects, tasks and progress from this browser."))return;
 localStorage.removeItem(KEY);location.reload();
}

renderDashboard();renderTasks();renderSyllabus();
</script>
</body>
</html>
