# slam-trials

A modular **Visual SLAM** (Simultaneous Localization and Mapping) playground focused on drone navigation. The goal of this repo is to experiment with a production-grade SLAM stack while keeping the learning experience friendly and structured.

## Why?
- Understand core SLAM building blocks from features to full system integration.
- Prototype drone-ready localization pipelines with room for sensor fusion.
- Grow the project week-by-week following the SLAM master plan included in this repo.

## Repository Highlights
- Layered architecture (data → features → tracking → mapping → optimization) inspired by ORB‑SLAM style systems.
- Hooks for dataset loaders (TUM, EuRoC, KITTI) to test on real sequences.
- Clean separation between tracking, mapping, optimization, visualization, and evaluation modules.
- Ready-to-extend placeholders for IMU/GPS fusion, relocalization, and benchmarking.

## Getting Started
1. **Clone the repo**
   ```bash
   git clone <your-fork-url> slam-trials
   cd slam-trials
   ```

2. **Set up the Python environment** (installs uv if missing, creates `.venv`, installs deps):
   ```bash
   ./scripts/set_env.sh
   ```

3. **Activate the virtual environment**
   ```bash
   source .venv/bin/activate
   ```

4. **Plan your sprint**
   - Week 0: repository + environment setup ✅
   - Week 1+: follow `SLAM_MASTER_PLAN_V2.md` for incremental milestones.

## Repo Roadmap (Quick View)
| Phase | Focus | Notes |
|-------|-------|-------|
| Week 0 | Setup | Repo structure, env, tools |
| Weeks 1-2 | Core foundation | Data structures, config, datasets |
| Weeks 3-6 | Features & Geometry | Detectors, matchers, initialization |
| Weeks 7-9 | Mapping & Tracking | Map management, relocalization |
| Weeks 10-11 | Visualization & Integration | Visualizer, main SLAM orchestrator |
| Weeks 12-13 | Evaluation & Polish | Metrics, docs, benchmarks |

Full breakdown lives in `SLAM_MASTER_PLAN_V2.md`.

## Contributing / Using
- Use issues or notes to track experiments.
- Keep modules focused; prefer small, composable functions.
- Write tests as you add functionality (see `tests/` directory layout).

## Week 0 Recap ✅
| Outcome | Notes |
|---------|-------|
| Repo initialized | Project skeleton + `git init` with clean history |
| Dependencies managed | `requirements.txt` locked + `scripts/set_env.sh` for uv/venv setup |
| Environment hurdle | `open3d` lacked Py3.12 wheels; resolved by adjusting version constraint |
| Documentation started | Friendly `README.md` + plan (`SLAM_MASTER_PLAN_V2.md`) kept locally |

## Next Steps
- Populate module stubs under `slam_modules/`.
- Start with dataset loaders + feature pipelines.
- Plug in drone-specific configs under `config/`.

Happy mapping! 🚁🗺️
