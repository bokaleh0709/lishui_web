const navLinks = [
  { href: "#about", label: "山居" },
  { href: "#rooms", label: "客房" },
  { href: "#route", label: "行程" },
  { href: "#booking", label: "预订" },
];

const roomCards = [
  {
    image: "/assets/room-cloud-king.png",
    alt: "云隐大床房的新中式山景客房，落地窗外可见山谷薄雾",
    title: "云隐大床房",
    description: "面向山谷的落地窗，适合两人入住。清晨有薄雾，夜里能看见村落灯火。",
    tags: ["2人", "山景窗", "含早餐"],
  },
  {
    image: "/assets/room-bamboo-family.png",
    alt: "竹语亲子套房的新中式家庭空间，竹木元素与儿童榻榻米阅读角",
    title: "竹语亲子套房",
    description: "一室一厅布局，配有儿童榻榻米和阅读角，留给家庭更松弛的相处空间。",
    tags: ["3-4人", "亲子友好", "独立客厅"],
  },
  {
    image: "/assets/room-riverside-terrace.png",
    alt: "溪畔露台房的新中式客房，私享露台茶席面向山间晚霞",
    title: "溪畔露台房",
    description: "自带户外露台，可预约围炉茶席。适合发呆、写作、拍照和看一场山间日落。",
    tags: ["2人", "私享露台", "茶席预约"],
  },
];

const timeline = [
  {
    day: "DAY 01",
    title: "古堰画乡 · 瓯江夜色",
    description: "下午抵达后前往古堰画乡，沿江散步、看帆影与老街。晚餐回民宿享用本地土鸡、溪鱼和时令山蔬。",
  },
  {
    day: "DAY 02",
    title: "云和梯田 · 山谷茶席",
    description: "清晨出发看梯田云海，中午品尝农家饭。下午回到民宿，预约一场竹林茶席或溪边轻徒步。",
  },
  {
    day: "DAY 03",
    title: "松阳古村 · 返程伴手礼",
    description: "睡到自然醒，早餐后前往松阳古村或缙云仙都。返程前可带走本地茶叶、笋干、黄粿与手作点心。",
  },
];

const experiences = [
  { title: "围炉煮茶", description: "山泉水、炭火、烤年糕，适合傍晚慢慢坐。" },
  { title: "溪边徒步", description: "轻量路线，沿竹林和溪谷行走，亲子也友好。" },
  { title: "在地餐桌", description: "用丽水时令食材做一桌舒服的家常风味。" },
  { title: "摄影采风", description: "梯田、古村、瓯江晨雾，适合日出日落拍摄。" },
];

export default function Home() {
  return (
    <>
      <header className="nav" aria-label="主导航">
        <a className="brand" href="#top" aria-label="云栖丽水首页">
          <span className="brand-mark" aria-hidden="true" />
          云栖丽水民宿
        </a>
        <nav className="nav-links" aria-label="页面导航">
          {navLinks.map((link) => (
            <a key={link.href} href={link.href}>
              {link.label}
            </a>
          ))}
        </nav>
        <a className="nav-cta" href="#booking">
          咨询入住
        </a>
      </header>

      <main id="top">
        <section className="hero" aria-label="云栖丽水民宿">
          <div className="season-carousel" aria-hidden="true">
            <div className="season-slide" />
            <div className="season-slide" />
            <div className="season-slide" />
            <div className="season-slide" />
          </div>
          <div className="hero-inner">
            <div>
              <p className="eyebrow">浙江丽水 · 山水慢住</p>
              <h1>住进瓯江云雾，醒来就是丽水。</h1>
              <p className="hero-copy">
                隐于古堰画乡与梯田山谷之间的度假民宿，把竹林、溪声、茶饭和轻徒步装进两三天的闲暇里。
              </p>
              <div className="hero-actions">
                <a className="button primary" href="#rooms">
                  查看房型
                </a>
                <a className="button" href="#route">
                  浏览玩法
                </a>
              </div>
            </div>
            <aside className="hero-panel" aria-label="民宿亮点">
              <strong>今日推荐</strong>
              <ul className="quick-list">
                <li>
                  <span>1</span>
                  <span>距离古堰画乡约 20 分钟车程，适合周末微度假。</span>
                </li>
                <li>
                  <span>2</span>
                  <span>山景露台、围炉茶席、在地早饭，入住即含管家行程建议。</span>
                </li>
                <li>
                  <span>3</span>
                  <span>可定制云和梯田、松阳古村、仙都缙云一日路线。</span>
                </li>
              </ul>
            </aside>
          </div>
          <ol className="season-dots" aria-hidden="true">
            <li />
            <li />
            <li />
            <li />
          </ol>
        </section>

        <section className="intro" id="about">
          <div className="section-inner intro-grid">
            <div className="photo-stack" aria-hidden="true">
              <img className="photo-large" src="/assets/yunhe-terraces-autumn.png" alt="" />
              <img className="photo-small" src="/assets/yunhe-terraces-winter.png" alt="" />
            </div>
            <div className="intro-text">
              <p className="section-kicker">ABOUT THE STAY</p>
              <h2>把丽水的清晨、山风和一桌家常菜，留给真正想慢下来的人。</h2>
              <p>
                云栖丽水民宿以轻度假为尺度设计：白天去瓯江边看画乡帆影，傍晚回到院子里喝茶，夜里听溪水和虫鸣。空间不追求夸张，保留木、石、竹与开阔窗景，让旅途有一种安静落地的感觉。
              </p>
              <p>
                适合情侣周末、亲友小聚、摄影采风和亲子自然体验。管家可协助安排包车、农家餐、茶席、徒步向导与周边景区建议。
              </p>
              <div className="stats" aria-label="民宿数据">
                <div className="stat">
                  <b>12</b>
                  <span>间山景客房</span>
                </div>
                <div className="stat">
                  <b>4</b>
                  <span>条精选路线</span>
                </div>
                <div className="stat">
                  <b>2晚</b>
                  <span>推荐慢住时长</span>
                </div>
              </div>
            </div>
          </div>
        </section>

        <section className="rooms" id="rooms">
          <div className="section-inner">
            <div className="section-head">
              <div>
                <p className="section-kicker">ROOMS</p>
                <h2>选一扇窗，装下丽水不同的山色。</h2>
              </div>
              <p className="section-note">每间客房均配备独立卫浴、干湿分离、舒适床品、空调地暖与山景休憩区。</p>
            </div>
            <div className="room-grid">
              {roomCards.map((room) => (
                <article className="room-card" key={room.title}>
                  <img src={room.image} alt={room.alt} />
                  <div className="room-body">
                    <h3>{room.title}</h3>
                    <p>{room.description}</p>
                    <div className="room-meta">
                      {room.tags.map((tag) => (
                        <span className="tag" key={tag}>
                          {tag}
                        </span>
                      ))}
                    </div>
                  </div>
                </article>
              ))}
            </div>
          </div>
        </section>

        <section className="route" id="route">
          <div className="section-inner route-layout">
            <aside className="route-aside">
              <p className="section-kicker">LOCAL ROUTE</p>
              <h2>三天两晚，不赶路也看得见精华。</h2>
              <p>以民宿为落脚点，串联丽水山水、人文村落和在地餐食。节奏舒展，适合自驾或包车。</p>
            </aside>
            <div className="timeline">
              {timeline.map((item) => (
                <article className="day" key={item.day}>
                  <div className="day-num">{item.day}</div>
                  <div>
                    <h3>{item.title}</h3>
                    <p>{item.description}</p>
                  </div>
                </article>
              ))}
            </div>
          </div>
        </section>

        <section className="experiences" aria-label="民宿体验">
          <div className="section-inner">
            <p className="section-kicker">EXPERIENCE</p>
            <h2>住在这里，不只是睡一晚。</h2>
            <div className="experience-grid">
              {experiences.map((experience) => (
                <article className="experience" key={experience.title}>
                  <h3>{experience.title}</h3>
                  <p>{experience.description}</p>
                </article>
              ))}
            </div>
          </div>
        </section>

        <section className="booking" id="booking">
          <div className="section-inner booking-box">
            <div>
              <p className="section-kicker">BOOKING</p>
              <h2>告诉我们你的出行时间，剩下的山路和晚风交给丽水。</h2>
              <p>提交信息后，管家将在 24 小时内联系你确认房态、价格和行程建议。节假日与梯田云海季建议提前 2-3 周咨询。</p>
            </div>
            <form className="booking-form">
              <label>
                姓名
                <input type="text" name="name" placeholder="例如：陈小姐" />
              </label>
              <label>
                入住日期
                <input type="date" name="date" />
              </label>
              <label>
                房型偏好
                <select name="room" defaultValue="云隐大床房">
                  <option>云隐大床房</option>
                  <option>竹语亲子套房</option>
                  <option>溪畔露台房</option>
                  <option>需要管家推荐</option>
                </select>
              </label>
              <label>
                备注
                <textarea name="message" placeholder="人数、天数、是否需要包车或行程建议" />
              </label>
              <button className="submit" type="button">
                发送咨询
              </button>
            </form>
          </div>
        </section>
      </main>

      <footer className="footer">
        <div className="footer-inner">
          <span>云栖丽水民宿 · 浙江丽水山水度假</span>
          <span>咨询电话：0578-888-2026 · 地址：浙江省丽水市莲都区山谷民宿示范片区</span>
        </div>
      </footer>
    </>
  );
}
