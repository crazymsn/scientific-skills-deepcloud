<div align="center">

<img src="assets/deepcloud.jpg" width="112" alt="DeepCloud 公司标志">

# Scientific Skills DeepCloud

### DeepCloud 科研技能库 · 198 个 Agent Skills

为 DeepLab 用户和兼容 Agent Skills 的智能体提供可按需使用的科研技能，涵盖文献检索、数据分析、生物信息学、化学及更多领域。

**[DeepLab 图文教程](#在-deeplab-中安装技能)** &nbsp;·&nbsp; **[全量下载](#一次性下载全部-198-个技能)** &nbsp;·&nbsp; **[技能索引](#skill-index)** &nbsp;·&nbsp; **[联系我们](#联系我们)**

[Apache License 2.0](LICENSE) &nbsp;·&nbsp; [DeepCloud / Agent Link](https://github.com/crazymsn/Agent-Link)

</div>

## 快速开始

| 你想做什么 | 从哪里开始 |
| --- | --- |
| 在 DeepLab 里找并安装某一项 | [在 DeepLab 中安装技能](#在-deeplab-中安装技能) |
| 让其他智能体读取技能，或把 198 个技能下载到本地 | [一次性下载全部 198 个技能](#一次性下载全部-198-个技能) · [智能体使用指南](#智能体使用指南) |
| GitHub 拉取列表只到 `canvas-design` | [排查只显示前 20 项](#排查只显示前-20-项) |

## 在 DeepLab 中安装技能

### 1. 打开「添加技能」

在 DeepLab 左侧点击 **实验室**，选择上方的 **技能** 标签，再点击右侧的 **＋ 添加技能**。

![DeepLab 实验室的技能页：左侧是实验室入口，右上角是添加技能按钮](assets/deeplab-lab-skills.png)

### 2. 从 GitHub 拉取

如果弹窗提供 **安装到** 选项，先确认目标。在右侧 **从 GitHub 引入** 粘贴下面的仓库地址，然后点击 **拉取**。不要将地址填入左侧的技能市场搜索框。

```text
https://github.com/crazymsn/scientific-skills-deepcloud
```

![DeepLab 添加技能弹窗：右侧输入 GitHub 仓库地址并拉取，结果卡片各有安装按钮](assets/deeplab-github-import.png)

### 3. 安装并确认

在右侧结果列表中滚动，找到需要的技能，点击该卡片的 **安装**。返回 **实验室 → 技能** 后，选择左侧的 **已安装**，按名称确认。

**「拉取」会查找候选技能，但不会安装。** 如果结果卡片只有各自的「安装」按钮，就需要逐项安装。

### 排查只显示前 20 项

如果右侧列表滚动到底，最后一项是 [`canvas-design`](skills/canvas-design/SKILL.md)，这是本仓库按名称排序的第 20 项。第 21 项是 [`cbioportal-database`](skills/cbioportal-database/SKILL.md)。GitHub 目录接口和文件树均可列出全部 198 项；如果 DeepLab 仍只显示前 20 项，不要把该列表当成完整索引。

可先用下面的 Git 或 ZIP 方法一次取得完整目录。若要反馈客户端问题，请通过[联系我们](#联系我们)提供 DeepLab 版本、最后一项的名称，以及可用的脱敏错误日志。请勿提供 API 令牌。

## 一次性下载全部 198 个技能

两种方式都包含完整的技能目录及附件，不只是 `SKILL.md`。

- **不需要 Git：** [下载 GitHub ZIP](https://github.com/crazymsn/scientific-skills-deepcloud/archive/refs/heads/main.zip)，解压后打开 `scientific-skills-deepcloud-main/skills/`。
- **使用 Git：** 在终端运行以下命令。下载完成后，所有技能位于 `scientific-skills-deepcloud/skills/`。

  ```sh
  git clone --depth 1 https://github.com/crazymsn/scientific-skills-deepcloud.git
  ```

**下载不等于安装。** 整仓 ZIP 是下载包，尚未验证能通过 DeepLab 的「上传技能包」一次安装全量技能。

进入解压目录或克隆目录，运行以下命令验证当前合集有 `198` 个技能：

**Windows PowerShell**

```powershell
(Get-ChildItem -Path skills -Directory | Where-Object {
    Test-Path -LiteralPath (Join-Path $_.FullName 'SKILL.md') -PathType Leaf
} | Measure-Object).Count
```

**macOS / Linux**

```sh
for manifest in skills/*/SKILL.md; do
  if [ -f "$manifest" ]; then printf '%s\n' "$manifest"; fi
done | wc -l
```

## 智能体使用指南

1. 用 Git 或 ZIP 获取完整仓库。不要用 DeepLab 的拉取预览作为索引；可用下方的 [Skill Index](#skill-index) 或枚举 `skills/*/SKILL.md`。
2. 按当前任务选择技能，先阅读该目录的 `SKILL.md`，再按需读取同目录的 `references/`、`scripts/` 和 `assets/`。如果要安装，请保留整个技能目录，否则引用的附件可能丢失。
3. 使用目标客户端支持的导入方法或技能目录。下载不会自动启用技能或安装运行依赖；运行脚本前请检查其代码与依赖。

## Repository Structure

```
skills/
  <skill-name>/
    SKILL.md        # manifest with name, description and usage instructions
    references/     # supporting documentation (where applicable)
    scripts/        # helper scripts (where applicable)
    assets/         # templates, fonts, and other assets (where applicable)
```

## Installation

如果使用支持 `~/.claude/skills/` 的客户端，可以从克隆目录中手动复制单个技能。例如，在 macOS / Linux 上安装 `aeon`：

```sh
mkdir -p "$HOME/.claude/skills"
cp -R scientific-skills-deepcloud/skills/aeon "$HOME/.claude/skills/"
```

这不是 DeepLab 的安装路径。复制前请检查是否已有同名技能，避免覆盖自定义内容。

## 关于 DeepCloud

深度云创科技（DeepCloud）维护 [Agent Link](https://github.com/crazymsn/Agent-Link)。Agent Link 是统一的 AI Agent 桌面应用和本地网关，可集中配置多个 AI 编程智能体、模型提供商、订阅账号和本地模型。本仓库发布科研技能合集，不是 DeepLab 客户端下载页。

## 联系我们

如需产品支持、个人或企业智能体部署协助，或洽谈商务合作，请扫描二维码联系深度云创科技（DeepCloud）。

<img src="assets/contact-qr.png" width="220" alt="DeepCloud 联系二维码">

## Skill Index

| # | Skill | Description |
|---|-------|-------------|
| 1 | [`adaptyv`](skills/adaptyv/SKILL.md) | Cloud laboratory platform for automated protein testing and validation. Use when designing proteins and needing experimental validation including binding assays, expression testing, thermostability measurements, enzyme activity assays, o... |
| 2 | [`aeon`](skills/aeon/SKILL.md) | This skill should be used for time series machine learning tasks including classification, regression, clustering, forecasting, anomaly detection, segmentation, and similarity search. Use when working with temporal data, sequential patte... |
| 3 | [`agent-lifecycle-management`](skills/agent-lifecycle-management/SKILL.md) | Manage agent runtime lifecycles from spawn through context fork, permission shaping, transcript recording, progress streaming, and deterministic cleanup. Use when Codex needs to implement or audit agent spawning, resume support, backgrou... |
| 4 | [`algorithmic-art`](skills/algorithmic-art/SKILL.md) | Creating algorithmic art using p5.js with seeded randomness and interactive parameter exploration. Use this when users request creating art using code, generative art, algorithmic art, flow fields, or particle systems. Create original al... |
| 5 | [`alpha-vantage`](skills/alpha-vantage/SKILL.md) | Access real-time and historical stock market data, forex rates, cryptocurrency prices, commodities, economic indicators, and 50+ technical indicators via the Alpha Vantage API. Use when fetching stock prices (OHLCV), company fundamentals... |
| 6 | [`alphafold-database`](skills/alphafold-database/SKILL.md) | Access AlphaFold 200M+ AI-predicted protein structures. Retrieve structures by UniProt ID, download PDB/mmCIF files, analyze confidence metrics (pLDDT, PAE), for drug discovery and structural biology. |
| 7 | [`anndata`](skills/anndata/SKILL.md) | Data structure for annotated matrices in single-cell analysis. Use when working with .h5ad files or integrating with the scverse ecosystem. This is the data format skill—for analysis workflows use scanpy; for probabilistic models use scv... |
| 8 | [`arboreto`](skills/arboreto/SKILL.md) | Infer gene regulatory networks (GRNs) from gene expression data using scalable algorithms (GRNBoost2, GENIE3). Use when analyzing transcriptomics data (bulk RNA-seq, single-cell RNA-seq) to identify transcription factor-target gene relat... |
| 9 | [`arxiv-database`](skills/arxiv-database/SKILL.md) | Search and retrieve preprints from arXiv via the Atom API. Use this skill when searching for papers in physics, mathematics, computer science, quantitative biology, quantitative finance, statistics, electrical engineering, or economics b... |
| 10 | [`astropy`](skills/astropy/SKILL.md) | Comprehensive Python library for astronomy and astrophysics. This skill should be used when working with astronomical data including celestial coordinates, physical units, FITS files, cosmological calculations, time systems, tables, worl... |
| 11 | [`benchling-integration`](skills/benchling-integration/SKILL.md) | Benchling R&D platform integration. Access registry (DNA, proteins), inventory, ELN entries, workflows via API, build Benchling Apps, query Data Warehouse, for lab data management automation. |
| 12 | [`bgpt-paper-search`](skills/bgpt-paper-search/SKILL.md) | Search scientific papers and retrieve structured experimental data extracted from full-text studies via the BGPT MCP server. Returns 25+ fields per paper including methods, results, sample sizes, quality scores, and conclusions. Use for ... |
| 13 | [`bindingdb-database`](skills/bindingdb-database/SKILL.md) | Query BindingDB for measured drug-target binding affinities (Ki, Kd, IC50, EC50). Search by target (UniProt ID), compound (SMILES/name), or pathogen. Essential for drug discovery, lead optimization, polypharmacology analysis, and structu... |
| 14 | [`biopython`](skills/biopython/SKILL.md) | Comprehensive molecular biology toolkit. Use for sequence manipulation, file parsing (FASTA/GenBank/PDB), phylogenetics, and programmatic NCBI/PubMed access (Bio.Entrez). Best for batch processing, custom bioinformatics pipelines, BLAST ... |
| 15 | [`biorxiv-database`](skills/biorxiv-database/SKILL.md) | Efficient database search tool for bioRxiv preprint server. Use this skill when searching for life sciences preprints by keywords, authors, date ranges, or categories, retrieving paper metadata, downloading PDFs, or conducting literature... |
| 16 | [`bioservices`](skills/bioservices/SKILL.md) | Unified Python interface to 40+ bioinformatics services. Use when querying multiple databases (UniProt, KEGG, ChEMBL, Reactome) in a single workflow with consistent API. Best for cross-database analysis, ID mapping across services. For q... |
| 17 | [`blast-radius-permission`](skills/blast-radius-permission/SKILL.md) | Design or audit permission systems that combine rule-based allow ask deny logic, safety checks, auto-mode classifiers, dangerous-rule stripping, and blast-radius-aware user confirmation. Use when Codex needs to build or review tool permi... |
| 18 | [`brand-guidelines`](skills/brand-guidelines/SKILL.md) | Applies Anthropic's official brand colors and typography to any sort of artifact that may benefit from having Anthropic's look-and-feel. Use it when brand colors or style guidelines, visual formatting, or company design standards apply. |
| 19 | [`brenda-database`](skills/brenda-database/SKILL.md) | Access BRENDA enzyme database via SOAP API. Retrieve kinetic parameters (Km, kcat), reaction equations, organism data, and substrate-specific enzyme information for biochemical research and metabolic pathway analysis. |
| 20 | [`canvas-design`](skills/canvas-design/SKILL.md) | Create beautiful visual art in .png and .pdf documents using design philosophy. You should use this skill when the user asks to create a poster, piece of art, design, or other static piece. Create original visual designs, never copying e... |
| 21 | [`cbioportal-database`](skills/cbioportal-database/SKILL.md) | Query cBioPortal for cancer genomics data including somatic mutations, copy number alterations, gene expression, and survival data across hundreds of cancer studies. Essential for cancer target validation, oncogene/tumor suppressor analy... |
| 22 | [`cellxgene-census`](skills/cellxgene-census/SKILL.md) | Query the CELLxGENE Census (61M+ cells) programmatically. Use when you need expression data across tissues, diseases, or cell types from the largest curated single-cell atlas. Best for population-scale queries, reference atlas comparison... |
| 23 | [`chembl-database`](skills/chembl-database/SKILL.md) | Query ChEMBL bioactive molecules and drug discovery data. Search compounds by structure/properties, retrieve bioactivity data (IC50, Ki), find inhibitors, perform SAR studies, for medicinal chemistry. |
| 24 | [`cirq`](skills/cirq/SKILL.md) | Google quantum computing framework. Use when targeting Google Quantum AI hardware, designing noise-aware circuits, or running quantum characterization experiments. Best for Google hardware, noise modeling, and low-level circuit design. F... |
| 25 | [`citation-management`](skills/citation-management/SKILL.md) | Comprehensive citation management for academic research. Search Google Scholar and PubMed for papers, extract accurate metadata, validate citations, and generate properly formatted BibTeX entries. This skill should be used when you need ... |
| 26 | [`claude-api`](skills/claude-api/SKILL.md) | Build apps with the Claude API or Anthropic SDK. TRIGGER when: code imports `anthropic`/`@anthropic-ai/sdk`/`claude_agent_sdk`, or user asks to use Claude API, Anthropic SDKs, or Agent SDK. DO NOT TRIGGER when: code imports `openai`/othe... |
| 27 | [`clinical-decision-support`](skills/clinical-decision-support/SKILL.md) | Generate professional clinical decision support (CDS) documents for pharmaceutical and clinical research settings, including patient cohort analyses (biomarker-stratified with outcomes) and treatment recommendation reports (evidence-base... |
| 28 | [`clinical-reports`](skills/clinical-reports/SKILL.md) | Write comprehensive clinical reports including case reports (CARE guidelines), diagnostic reports (radiology/pathology/lab), clinical trial reports (ICH-E3, SAE, CSR), and patient documentation (SOAP, H&P, discharge summaries). Full supp... |
| 29 | [`clinicaltrials-database`](skills/clinicaltrials-database/SKILL.md) | Query ClinicalTrials.gov via API v2. Search trials by condition, drug, location, status, or phase. Retrieve trial details by NCT ID, export data, for clinical research and patient matching. |
| 30 | [`clinpgx-database`](skills/clinpgx-database/SKILL.md) | Access ClinPGx pharmacogenomics data (successor to PharmGKB). Query gene-drug interactions, CPIC guidelines, allele functions, for precision medicine and genotype-guided dosing decisions. |
| 31 | [`clinvar-database`](skills/clinvar-database/SKILL.md) | Query NCBI ClinVar for variant clinical significance. Search by gene/position, interpret pathogenicity classifications, access via E-utilities API or FTP, annotate VCFs, for genomic medicine. |
| 32 | [`cobrapy`](skills/cobrapy/SKILL.md) | Constraint-based metabolic modeling (COBRA). FBA, FVA, gene knockouts, flux sampling, SBML models, for systems biology and metabolic engineering analysis. |
| 33 | [`consciousness-council`](skills/consciousness-council/SKILL.md) | Run a multi-perspective Mind Council deliberation on any question, decision, or creative challenge. Use this skill whenever the user wants diverse viewpoints, needs help making a tough decision, asks for a council/panel/board discussion,... |
| 34 | [`context-hygiene-system`](skills/context-hygiene-system/SKILL.md) | Keep long-running agent conversations healthy with attachment filtering, tool-result budgeting, snip and microcompact passes, context collapse, autocompact, reactive recovery, and queued-command hygiene. Use when Codex needs to build or ... |
| 35 | [`cosmic-database`](skills/cosmic-database/SKILL.md) | Access COSMIC cancer mutation database. Query somatic mutations, Cancer Gene Census, mutational signatures, gene fusions, for cancer research and precision oncology. Requires authentication. |
| 36 | [`dask`](skills/dask/SKILL.md) | Distributed computing for larger-than-RAM pandas/NumPy workflows. Use when you need to scale existing pandas/NumPy code beyond memory or across clusters. Best for parallel file processing, distributed ML, integration with existing pandas... |
| 37 | [`datacommons-client`](skills/datacommons-client/SKILL.md) | Work with Data Commons, a platform providing programmatic access to public statistical data from global sources. Use this skill when working with demographic data, economic indicators, health statistics, environmental data, or any public... |
| 38 | [`datamol`](skills/datamol/SKILL.md) | Pythonic wrapper around RDKit with simplified interface and sensible defaults. Preferred for standard drug discovery including SMILES parsing, standardization, descriptors, fingerprints, clustering, 3D conformers, parallel processing. Re... |
| 39 | [`deepchem`](skills/deepchem/SKILL.md) | Molecular ML with diverse featurizers and pre-built datasets. Use for property prediction (ADMET, toxicity) with traditional ML or GNNs when you want extensive featurization options and MoleculeNet benchmarks. Best for quick experiments ... |
| 40 | [`deeptools`](skills/deeptools/SKILL.md) | NGS analysis toolkit. BAM to bigWig conversion, QC (correlation, PCA, fingerprints), heatmaps/profiles (TSS, peaks), for ChIP-seq, RNA-seq, ATAC-seq visualization. |
| 41 | [`denario`](skills/denario/SKILL.md) | Multiagent AI system for scientific research assistance that automates research workflows from data analysis to publication. This skill should be used when generating research ideas from datasets, developing research methodologies, execu... |
| 42 | [`depmap`](skills/depmap/SKILL.md) | Query the Cancer Dependency Map (DepMap) for cancer cell line gene dependency scores (CRISPR Chronos), drug sensitivity data, and gene effect profiles. Use for identifying cancer-specific vulnerabilities, synthetic lethal interactions, a... |
| 43 | [`dhdna-profiler`](skills/dhdna-profiler/SKILL.md) | Extract cognitive patterns and thinking fingerprints from any text. Use this skill when the user wants to analyze how someone thinks, understand cognitive style, profile writing or speech patterns, compare thinking styles between people,... |
| 44 | [`diffdock`](skills/diffdock/SKILL.md) | Diffusion-based molecular docking. Predict protein-ligand binding poses from PDB/SMILES, confidence scores, virtual screening, for structure-based drug design. Not for affinity prediction. |
| 45 | [`dnanexus-integration`](skills/dnanexus-integration/SKILL.md) | DNAnexus cloud genomics platform. Build apps/applets, manage data (upload/download), dxpy Python SDK, run workflows, FASTQ/BAM/VCF, for genomics pipeline development and execution. |
| 46 | [`doc-coauthoring`](skills/doc-coauthoring/SKILL.md) | Guide users through a structured workflow for co-authoring documentation. Use when user wants to write documentation, proposals, technical specs, decision docs, or similar structured content. This workflow helps users efficiently transfe... |
| 47 | [`docx`](skills/docx/SKILL.md) | Use this skill whenever the user wants to create, read, edit, or manipulate Word documents (.docx files). Triggers include: any mention of 'Word doc', 'word document', '.docx', or requests to produce professional documents with formattin... |
| 48 | [`drugbank-database`](skills/drugbank-database/SKILL.md) | Access and analyze comprehensive drug information from the DrugBank database including drug properties, interactions, targets, pathways, chemical structures, and pharmacology data. This skill should be used when working with pharmaceutic... |
| 49 | [`edgartools`](skills/edgartools/SKILL.md) | Python library for accessing, analyzing, and extracting data from SEC EDGAR filings. Use when working with SEC filings, financial statements (income statement, balance sheet, cash flow), XBRL financial data, insider trading (Form 4), ins... |
| 50 | [`ena-database`](skills/ena-database/SKILL.md) | Access European Nucleotide Archive via API/FTP. Retrieve DNA/RNA sequences, raw reads (FASTQ), genome assemblies by accession, for genomics and bioinformatics pipelines. Supports multiple formats. |
| 51 | [`ensembl-database`](skills/ensembl-database/SKILL.md) | Query Ensembl genome database REST API for 250+ species. Gene lookups, sequence retrieval, variant analysis, comparative genomics, orthologs, VEP predictions, for genomic research. |
| 52 | [`esm`](skills/esm/SKILL.md) | Comprehensive toolkit for protein language models including ESM3 (generative multimodal protein design across sequence, structure, and function) and ESM C (efficient protein embeddings and representations). Use this skill when working wi... |
| 53 | [`etetoolkit`](skills/etetoolkit/SKILL.md) | Phylogenetic tree toolkit (ETE). Tree manipulation (Newick/NHX), evolutionary event detection, orthology/paralogy, NCBI taxonomy, visualization (PDF/SVG), for phylogenomics. |
| 54 | [`example`](skills/example/SKILL.md) | Example skill to verify that opencode-workspace skills are visible to the Runner agent. |
| 55 | [`exploratory-data-analysis`](skills/exploratory-data-analysis/SKILL.md) | Perform comprehensive exploratory data analysis on scientific data files across 200+ file formats. This skill should be used when analyzing any scientific data file to understand its structure, content, quality, and characteristics. Auto... |
| 56 | [`fda-database`](skills/fda-database/SKILL.md) | Query openFDA API for drugs, devices, adverse events, recalls, regulatory submissions (510k, PMA), substance identification (UNII), for FDA regulatory data analysis and safety research. |
| 57 | [`flowio`](skills/flowio/SKILL.md) | Parse FCS (Flow Cytometry Standard) files v2.0-3.1. Extract events as NumPy arrays, read metadata/channels, convert to CSV/DataFrame, for flow cytometry data preprocessing. |
| 58 | [`fluidsim`](skills/fluidsim/SKILL.md) | Framework for computational fluid dynamics simulations using Python. Use when running fluid dynamics simulations including Navier-Stokes equations (2D/3D), shallow water equations, stratified flows, or when analyzing turbulence, vortex d... |
| 59 | [`fred-economic-data`](skills/fred-economic-data/SKILL.md) | Query FRED (Federal Reserve Economic Data) API for 800,000+ economic time series from 100+ sources. Access GDP, unemployment, inflation, interest rates, exchange rates, housing, and regional data. Use for macroeconomic analysis, financia... |
| 60 | [`frontend-design`](skills/frontend-design/SKILL.md) | Create distinctive, production-grade frontend interfaces with high design quality. Use this skill when the user asks to build web components, pages, artifacts, posters, or applications (examples include websites, landing pages, dashboard... |
| 61 | [`gene-database`](skills/gene-database/SKILL.md) | Query NCBI Gene via E-utilities/Datasets API. Search by symbol/ID, retrieve gene info (RefSeqs, GO, locations, phenotypes), batch lookups, for gene annotation and functional analysis. |
| 62 | [`generate-image`](skills/generate-image/SKILL.md) | Generate or edit images using AI models (FLUX, Nano Banana 2). Use for general-purpose image generation including photos, illustrations, artwork, visual assets, concept art, and any image that is not a technical diagram or schematic. For... |
| 63 | [`geniml`](skills/geniml/SKILL.md) | This skill should be used when working with genomic interval data (BED files) for machine learning tasks. Use for training region embeddings (Region2Vec, BEDspace), single-cell ATAC-seq analysis (scEmbed), building consensus peaks (unive... |
| 64 | [`geo-database`](skills/geo-database/SKILL.md) | Access NCBI GEO for gene expression/genomics data. Search/download microarray and RNA-seq datasets (GSE, GSM, GPL), retrieve SOFT/Matrix files, for transcriptomics and expression analysis. |
| 65 | [`geomaster`](skills/geomaster/SKILL.md) | Comprehensive geospatial science skill covering remote sensing, GIS, spatial analysis, machine learning for earth observation, and 30+ scientific domains. Supports satellite imagery processing (Sentinel, Landsat, MODIS, SAR, hyperspectra... |
| 66 | [`geopandas`](skills/geopandas/SKILL.md) | Python library for working with geospatial vector data including shapefiles, GeoJSON, and GeoPackage files. Use when working with geographic data for spatial analysis, geometric operations, coordinate transformations, spatial joins, over... |
| 67 | [`get-available-resources`](skills/get-available-resources/SKILL.md) | This skill should be used at the start of any computationally intensive scientific task to detect and report available system resources (CPU cores, GPUs, memory, disk space). It creates a JSON file with resource information and strategic... |
| 68 | [`gget`](skills/gget/SKILL.md) | Fast CLI/Python queries to 20+ bioinformatics databases. Use for quick lookups: gene info, BLAST searches, AlphaFold structures, enrichment analysis. Best for interactive exploration, simple queries. For batch processing or advanced BLAS... |
| 69 | [`ginkgo-cloud-lab`](skills/ginkgo-cloud-lab/SKILL.md) | Submit and manage protocols on Ginkgo Bioworks Cloud Lab (cloud.ginkgo.bio), a web-based interface for autonomous lab execution on Reconfigurable Automation Carts (RACs). Use when the user wants to run cell-free protein expression (valid... |
| 70 | [`glycoengineering`](skills/glycoengineering/SKILL.md) | Analyze and engineer protein glycosylation. Scan sequences for N-glycosylation sequons (N-X-S/T), predict O-glycosylation hotspots, and access curated glycoengineering tools (NetOGlyc, GlycoShield, GlycoWorkbench). For glycoprotein engin... |
| 71 | [`gnomad-database`](skills/gnomad-database/SKILL.md) | Query gnomAD (Genome Aggregation Database) for population allele frequencies, variant constraint scores (pLI, LOEUF), and loss-of-function intolerance. Essential for variant pathogenicity interpretation, rare disease genetics, and identi... |
| 72 | [`gtars`](skills/gtars/SKILL.md) | High-performance toolkit for genomic interval analysis in Rust with Python bindings. Use when working with genomic regions, BED files, coverage tracks, overlap detection, tokenization for ML models, or fragment analysis in computational ... |
| 73 | [`gtex-database`](skills/gtex-database/SKILL.md) | Query GTEx (Genotype-Tissue Expression) portal for tissue-specific gene expression, eQTLs (expression quantitative trait loci), and sQTLs. Essential for linking GWAS variants to gene regulation, understanding tissue-specific expression, ... |
| 74 | [`gwas-database`](skills/gwas-database/SKILL.md) | Query NHGRI-EBI GWAS Catalog for SNP-trait associations. Search variants by rs ID, disease/trait, gene, retrieve p-values and summary statistics, for genetic epidemiology and polygenic risk scores. |
| 75 | [`hedgefundmonitor`](skills/hedgefundmonitor/SKILL.md) | Query the OFR (Office of Financial Research) Hedge Fund Monitor API for hedge fund data including SEC Form PF aggregated statistics, CFTC Traders in Financial Futures, FICC Sponsored Repo volumes, and FRB SCOOS dealer financing terms. Ac... |
| 76 | [`histolab`](skills/histolab/SKILL.md) | Lightweight WSI tile extraction and preprocessing. Use for basic slide processing tissue detection, tile extraction, stain normalization for H&E images. Best for simple pipelines, dataset preparation, quick tile-based analysis. For advan... |
| 77 | [`hmdb-database`](skills/hmdb-database/SKILL.md) | Access Human Metabolome Database (220K+ metabolites). Search by name/ID/structure, retrieve chemical properties, biomarker data, NMR/MS spectra, pathways, for metabolomics and identification. |
| 78 | [`hook-governance-layer`](skills/hook-governance-layer/SKILL.md) | Design, review, or extend hook-based governance layers for tool runtimes with pre and post hooks, permission mediation, continuation control, additional context injection, and non-fatal hook errors. Use when Codex needs to build or audit... |
| 79 | [`hypogenic`](skills/hypogenic/SKILL.md) | Automated LLM-driven hypothesis generation and testing on tabular datasets. Use when you want to systematically explore hypotheses about patterns in empirical data (e.g., deception detection, content analysis). Combines literature insigh... |
| 80 | [`hypothesis-generation`](skills/hypothesis-generation/SKILL.md) | Structured hypothesis formulation from observations. Use when you have experimental observations or data and need to formulate testable hypotheses with predictions, propose mechanisms, and design experiments to test them. Follows scienti... |
| 81 | [`imaging-data-commons`](skills/imaging-data-commons/SKILL.md) | Query and download public cancer imaging data from NCI Imaging Data Commons using idc-index. Use for accessing large-scale radiology (CT, MR, PET) and pathology datasets for AI training or research. No authentication required. Query by m... |
| 82 | [`infographics`](skills/infographics/SKILL.md) | Create professional infographics using Nano Banana Pro AI with smart iterative refinement. Uses Gemini 3 Pro for quality review. Integrates research-lookup and web search for accurate data. Supports 10 infographic types, 8 industry style... |
| 83 | [`internal-comms`](skills/internal-comms/SKILL.md) | A set of resources to help me write all kinds of internal communications, using the formats that my company likes to use. Claude should use this skill whenever asked to write some sort of internal communications (status reports, leadersh... |
| 84 | [`interpro-database`](skills/interpro-database/SKILL.md) | Query InterPro for protein family, domain, and functional site annotations. Integrates Pfam, PANTHER, PRINTS, SMART, SUPERFAMILY, and 11 other member databases. Use for protein function prediction, domain architecture analysis, evolution... |
| 85 | [`iso-13485-certification`](skills/iso-13485-certification/SKILL.md) | Comprehensive toolkit for preparing ISO 13485 certification documentation for medical device Quality Management Systems. Use when users need help with ISO 13485 QMS documentation, including (1) conducting gap analysis of existing documen... |
| 86 | [`jaspar-database`](skills/jaspar-database/SKILL.md) | Query JASPAR for transcription factor binding site (TFBS) profiles (PWMs/PFMs). Search by TF name, species, or class; scan DNA sequences for TF binding sites; compare matrices; essential for regulatory genomics, motif analysis, and GWAS ... |
| 87 | [`kegg-database`](skills/kegg-database/SKILL.md) | Direct REST API access to KEGG (academic use only). Pathway analysis, gene-pathway mapping, metabolic pathways, drug interactions, ID conversion. For Python workflows with multiple databases, prefer bioservices. Use this for direct HTTP/... |
| 88 | [`labarchive-integration`](skills/labarchive-integration/SKILL.md) | Electronic lab notebook API integration. Access notebooks, manage entries/attachments, backup notebooks, integrate with Protocols.io/Jupyter/REDCap, for programmatic ELN workflows. |
| 89 | [`lamindb`](skills/lamindb/SKILL.md) | This skill should be used when working with LaminDB, an open-source data framework for biology that makes data queryable, traceable, reproducible, and FAIR. Use when managing biological datasets (scRNA-seq, spatial, flow cytometry, etc.)... |
| 90 | [`latchbio-integration`](skills/latchbio-integration/SKILL.md) | Latch platform for bioinformatics workflows. Build pipelines with Latch SDK, @workflow/@task decorators, deploy serverless workflows, LatchFile/LatchDir, Nextflow/Snakemake integration. |
| 91 | [`latex-posters`](skills/latex-posters/SKILL.md) | Create professional research posters in LaTeX using beamerposter, tikzposter, or baposter. Support for conference presentations, academic posters, and scientific communication. Includes layout design, color schemes, multi-column formats,... |
| 92 | [`literature-review`](skills/literature-review/SKILL.md) | Conduct comprehensive, systematic literature reviews using multiple academic databases (PubMed, arXiv, bioRxiv, Semantic Scholar, etc.). This skill should be used when conducting systematic literature reviews, meta-analyses, research syn... |
| 93 | [`markdown-mermaid-writing`](skills/markdown-mermaid-writing/SKILL.md) | Comprehensive markdown and Mermaid diagram writing skill. Use when creating any scientific document, report, analysis, or visualization. Establishes text-based diagrams as the default documentation standard with full style guides (markdo... |
| 94 | [`market-research-reports`](skills/market-research-reports/SKILL.md) | Generate comprehensive market research reports (50+ pages) in the style of top consulting firms (McKinsey, BCG, Gartner). Features professional LaTeX formatting, extensive visual generation with scientific-schematics and generate-image, ... |
| 95 | [`markitdown`](skills/markitdown/SKILL.md) | Convert files and office documents to Markdown. Supports PDF, DOCX, PPTX, XLSX, images (with OCR), audio (with transcription), HTML, CSV, JSON, XML, ZIP, YouTube URLs, EPubs and more. |
| 96 | [`matchms`](skills/matchms/SKILL.md) | Spectral similarity and compound identification for metabolomics. Use for comparing mass spectra, computing similarity scores (cosine, modified cosine), and identifying unknown compounds from spectral libraries. Best for metabolite ident... |
| 97 | [`matlab`](skills/matlab/SKILL.md) | MATLAB and GNU Octave numerical computing for matrix operations, data analysis, visualization, and scientific computing. Use when writing MATLAB/Octave scripts for linear algebra, signal processing, image processing, differential equatio... |
| 98 | [`matplotlib`](skills/matplotlib/SKILL.md) | Low-level plotting library for full customization. Use when you need fine-grained control over every plot element, creating novel plot types, or integrating with specific scientific workflows. Export to PNG/PDF/SVG for publication. For q... |
| 99 | [`mcp-builder`](skills/mcp-builder/SKILL.md) | Guide for creating high-quality MCP (Model Context Protocol) servers that enable LLMs to interact with external services through well-designed tools. Use when building MCP servers to integrate external APIs or services, whether in Python... |
| 100 | [`mcp-integration-plane`](skills/mcp-integration-plane/SKILL.md) | Design, review, or debug MCP integration layers with multi-transport connectivity, auth lifecycle handling, tool and resource discovery, output persistence, session-expiry recovery, and elicitation support. Use when Codex needs to build ... |
| 101 | [`medchem`](skills/medchem/SKILL.md) | Medicinal chemistry filters. Apply drug-likeness rules (Lipinski, Veber), PAINS filters, structural alerts, complexity metrics, for compound prioritization and library filtering. |
| 102 | [`metabolomics-workbench-database`](skills/metabolomics-workbench-database/SKILL.md) | Access NIH Metabolomics Workbench via REST API (4,200+ studies). Query metabolites, RefMet nomenclature, MS/NMR data, m/z searches, study metadata, for metabolomics and biomarker discovery. |
| 103 | [`modal`](skills/modal/SKILL.md) | Run Python code in the cloud with serverless containers, GPUs, and autoscaling. Use when deploying ML models, running batch processing jobs, scheduling compute-intensive tasks, or serving APIs that require GPU acceleration or dynamic sca... |
| 104 | [`molecular-dynamics`](skills/molecular-dynamics/SKILL.md) | Run and analyze molecular dynamics simulations with OpenMM and MDAnalysis. Set up protein/small molecule systems, define force fields, run energy minimization and production MD, analyze trajectories (RMSD, RMSF, contact maps, free energy... |
| 105 | [`molfeat`](skills/molfeat/SKILL.md) | Molecular featurization for ML (100+ featurizers). ECFP, MACCS, descriptors, pretrained models (ChemBERTa), convert SMILES to features, for QSAR and molecular ML. |
| 106 | [`monarch-database`](skills/monarch-database/SKILL.md) | Query the Monarch Initiative knowledge graph for disease-gene-phenotype associations across species. Integrates OMIM, ORPHANET, HPO, ClinVar, and model organism databases. Use for rare disease gene discovery, phenotype-to-gene mapping, c... |
| 107 | [`multi-agent-orchestration`](skills/multi-agent-orchestration/SKILL.md) | Design, review, or operate multi-agent systems with role-specialized workers, scoped permissions, forked context, skill preloading, additive MCP connections, and explicit cleanup. Use when Codex needs to build or audit agent swarms, suba... |
| 108 | [`networkx`](skills/networkx/SKILL.md) | Comprehensive toolkit for creating, analyzing, and visualizing complex networks and graphs in Python. Use when working with network/graph data structures, analyzing relationships between entities, computing graph algorithms (shortest pat... |
| 109 | [`neurokit2`](skills/neurokit2/SKILL.md) | Comprehensive biosignal processing toolkit for analyzing physiological data including ECG, EEG, EDA, RSP, PPG, EMG, and EOG signals. Use this skill when processing cardiovascular signals, brain activity, electrodermal responses, respirat... |
| 110 | [`neuropixels-analysis`](skills/neuropixels-analysis/SKILL.md) | Neuropixels neural recording analysis. Load SpikeGLX/OpenEphys data, preprocess, motion correction, Kilosort4 spike sorting, quality metrics, Allen/IBL curation, AI-assisted visual analysis, for Neuropixels 1.0/2.0 extracellular electrop... |
| 111 | [`omero-integration`](skills/omero-integration/SKILL.md) | Microscopy data management platform. Access images via Python, retrieve datasets, analyze pixels, manage ROIs/annotations, batch processing, for high-content screening and microscopy workflows. |
| 112 | [`open-notebook`](skills/open-notebook/SKILL.md) | Self-hosted, open-source alternative to Google NotebookLM for AI-powered research and document analysis. Use when organizing research materials into notebooks, ingesting diverse content sources (PDFs, videos, audio, web pages, Office doc... |
| 113 | [`openalex-database`](skills/openalex-database/SKILL.md) | Query and analyze scholarly literature using the OpenAlex database. This skill should be used when searching for academic papers, analyzing research trends, finding works by authors or institutions, tracking citations, discovering open a... |
| 114 | [`opencode-session`](skills/opencode-session/SKILL.md) | 查询和管理 OpenCode 所有运行中的 Session。获取每个 Session 的 ID、标题、访问 URL，支持交互式切换、历史对话恢复。当用户问"查看所有 session"、"切换对话"、"恢复历史"等问题时使用。 |
| 115 | [`opentargets-database`](skills/opentargets-database/SKILL.md) | Query Open Targets Platform for target-disease associations, drug target discovery, tractability/safety data, genetics/omics evidence, known drugs, for therapeutic target identification. |
| 116 | [`opentrons-integration`](skills/opentrons-integration/SKILL.md) | Official Opentrons Protocol API for OT-2 and Flex robots. Use when writing protocols specifically for Opentrons hardware with full access to Protocol API v2 features. Best for production Opentrons protocols, official API compatibility. F... |
| 117 | [`paper-2-web`](skills/paper-2-web/SKILL.md) | This skill should be used when converting academic papers into promotional and presentation formats including interactive websites (Paper2Web), presentation videos (Paper2Video), and conference posters (Paper2Poster). Use this skill for ... |
| 118 | [`parallel-web`](skills/parallel-web/SKILL.md) | Search the web, extract URL content, and run deep research using the Parallel Chat API and Extract API. Use for ALL web searches, research queries, and general information gathering. Provides synthesized summaries with citations. |
| 119 | [`pathml`](skills/pathml/SKILL.md) | Full-featured computational pathology toolkit. Use for advanced WSI analysis including multiplexed immunofluorescence (CODEX, Vectra), nucleus segmentation, tissue graph construction, and ML model training on pathology data. Supports 160... |
| 120 | [`pdb-database`](skills/pdb-database/SKILL.md) | Access RCSB PDB for 3D protein/nucleic acid structures. Search by text/sequence/structure, download coordinates (PDB/mmCIF), retrieve metadata, for structural biology and drug discovery. |
| 121 | [`pdf`](skills/pdf/SKILL.md) | Use this skill whenever the user wants to do anything with PDF files. This includes reading or extracting text/tables from PDFs, combining or merging multiple PDFs into one, splitting PDFs apart, rotating pages, adding watermarks, creati... |
| 122 | [`peer-review`](skills/peer-review/SKILL.md) | Structured manuscript/grant review with checklist-based evaluation. Use when writing formal peer reviews with specific criteria methodology assessment, statistical validity, reporting standards compliance (CONSORT/STROBE), and constructi... |
| 123 | [`pennylane`](skills/pennylane/SKILL.md) | Hardware-agnostic quantum ML framework with automatic differentiation. Use when training quantum circuits via gradients, building hybrid quantum-classical models, or needing device portability across IBM/Google/Rigetti/IonQ. Best for var... |
| 124 | [`perplexity-search`](skills/perplexity-search/SKILL.md) | Perform AI-powered web searches with real-time information using Perplexity models via LiteLLM and OpenRouter. This skill should be used when conducting web searches for current information, finding recent scientific literature, getting ... |
| 125 | [`phylogenetics`](skills/phylogenetics/SKILL.md) | Build and analyze phylogenetic trees using MAFFT (multiple alignment), IQ-TREE 2 (maximum likelihood), and FastTree (fast NJ/ML). Visualize with ETE3 or FigTree. For evolutionary analysis, microbial genomics, viral phylodynamics, protein... |
| 126 | [`plotly`](skills/plotly/SKILL.md) | Interactive visualization library. Use when you need hover info, zoom, pan, or web-embeddable charts. Best for dashboards, exploratory analysis, and presentations. For static publication figures use matplotlib or scientific-visualization. |
| 127 | [`polars`](skills/polars/SKILL.md) | Fast in-memory DataFrame library for datasets that fit in RAM. Use when pandas is too slow but data still fits in memory. Lazy evaluation, parallel execution, Apache Arrow backend. Best for 1-100GB datasets, ETL pipelines, faster pandas ... |
| 128 | [`pptx`](skills/pptx/SKILL.md) | Use this skill any time a .pptx file is involved in any way — as input, output, or both. This includes: creating slide decks, pitch decks, or presentations; reading, parsing, or extracting text from any .pptx file (even if the extracted ... |
| 129 | [`pptx-posters`](skills/pptx-posters/SKILL.md) | Create research posters using HTML/CSS that can be exported to PDF or PPTX. Use this skill ONLY when the user explicitly requests PowerPoint/PPTX poster format. For standard research posters, use latex-posters instead. This skill provide... |
| 130 | [`primekg`](skills/primekg/SKILL.md) | Query the Precision Medicine Knowledge Graph (PrimeKG) for multiscale biological data including genes, drugs, diseases, phenotypes, and more. |
| 131 | [`prompt-assembly-architecture`](skills/prompt-assembly-architecture/SKILL.md) | Design, review, or refactor prompt assembly systems with static and dynamic prompt boundaries, section registries, cache-aware composition, feature-gated overlays, and session-specific instruction injection. Use when Codex needs to build... |
| 132 | [`prompt-cache-economics`](skills/prompt-cache-economics/SKILL.md) | Optimize prompt systems for cache efficiency, stable prefixes, fork-safe reuse, compact summarization, and instruction budgets. Use when Codex needs to design or audit prompt caching, prompt reuse, compaction prompts, skill listing budge... |
| 133 | [`protocolsio-integration`](skills/protocolsio-integration/SKILL.md) | Integration with protocols.io API for managing scientific protocols. This skill should be used when working with protocols.io to search, create, update, or publish protocols; manage protocol steps and materials; handle discussions and co... |
| 134 | [`pubchem-database`](skills/pubchem-database/SKILL.md) | Query PubChem via PUG-REST API/PubChemPy (110M+ compounds). Search by name/CID/SMILES, retrieve properties, similarity/substructure searches, bioactivity, for cheminformatics. |
| 135 | [`pubmed-database`](skills/pubmed-database/SKILL.md) | Direct REST API access to PubMed. Advanced Boolean/MeSH queries, E-utilities API, batch processing, citation management. For Python workflows, prefer biopython (Bio.Entrez). Use this for direct HTTP/REST work or custom API implementations. |
| 136 | [`pufferlib`](skills/pufferlib/SKILL.md) | High-performance reinforcement learning framework optimized for speed and scale. Use when you need fast parallel training, vectorized environments, multi-agent systems, or integration with game environments (Atari, Procgen, NetHack). Ach... |
| 137 | [`pydeseq2`](skills/pydeseq2/SKILL.md) | Differential gene expression analysis (Python DESeq2). Identify DE genes from bulk RNA-seq counts, Wald tests, FDR correction, volcano/MA plots, for RNA-seq analysis. |
| 138 | [`pydicom`](skills/pydicom/SKILL.md) | Python library for working with DICOM (Digital Imaging and Communications in Medicine) files. Use this skill when reading, writing, or modifying medical imaging data in DICOM format, extracting pixel data from medical images (CT, MRI, X-... |
| 139 | [`pyhealth`](skills/pyhealth/SKILL.md) | Comprehensive healthcare AI toolkit for developing, testing, and deploying machine learning models with clinical data. This skill should be used when working with electronic health records (EHR), clinical prediction tasks (mortality, rea... |
| 140 | [`pylabrobot`](skills/pylabrobot/SKILL.md) | Vendor-agnostic lab automation framework. Use when controlling multiple equipment types (Hamilton, Tecan, Opentrons, plate readers, pumps) or needing unified programming across different vendors. Best for complex workflows, multi-vendor ... |
| 141 | [`pymatgen`](skills/pymatgen/SKILL.md) | Materials science toolkit. Crystal structures (CIF, POSCAR), phase diagrams, band structure, DOS, Materials Project integration, format conversion, for computational materials science. |
| 142 | [`pymc`](skills/pymc/SKILL.md) | Bayesian modeling with PyMC. Build hierarchical models, MCMC (NUTS), variational inference, LOO/WAIC comparison, posterior checks, for probabilistic programming and inference. |
| 143 | [`pymoo`](skills/pymoo/SKILL.md) | Multi-objective optimization framework. NSGA-II, NSGA-III, MOEA/D, Pareto fronts, constraint handling, benchmarks (ZDT, DTLZ), for engineering design and optimization problems. |
| 144 | [`pyopenms`](skills/pyopenms/SKILL.md) | Complete mass spectrometry analysis platform. Use for proteomics workflows feature detection, peptide identification, protein quantification, and complex LC-MS/MS pipelines. Supports extensive file formats and algorithms. Best for proteo... |
| 145 | [`pysam`](skills/pysam/SKILL.md) | Genomic file toolkit. Read/write SAM/BAM/CRAM alignments, VCF/BCF variants, FASTA/FASTQ sequences, extract regions, calculate coverage, for NGS data processing pipelines. |
| 146 | [`pytdc`](skills/pytdc/SKILL.md) | Therapeutics Data Commons. AI-ready drug discovery datasets (ADME, toxicity, DTI), benchmarks, scaffold splits, molecular oracles, for therapeutic ML and pharmacological prediction. |
| 147 | [`pytorch-lightning`](skills/pytorch-lightning/SKILL.md) | Deep learning framework (PyTorch Lightning). Organize PyTorch code into LightningModules, configure Trainers for multi-GPU/TPU, implement data pipelines, callbacks, logging (W&B, TensorBoard), distributed training (DDP, FSDP, DeepSpeed),... |
| 148 | [`pyzotero`](skills/pyzotero/SKILL.md) | Interact with Zotero reference management libraries using the pyzotero Python client. Retrieve, create, update, and delete items, collections, tags, and attachments via the Zotero Web API v3. Use this skill when working with Zotero libra... |
| 149 | [`qiskit`](skills/qiskit/SKILL.md) | IBM quantum computing framework. Use when targeting IBM Quantum hardware, working with Qiskit Runtime for production workloads, or needing IBM optimization tools. Best for IBM hardware execution, quantum error mitigation, and enterprise ... |
| 150 | [`qutip`](skills/qutip/SKILL.md) | Quantum physics simulation library for open quantum systems. Use when studying master equations, Lindblad dynamics, decoherence, quantum optics, or cavity QED. Best for physics research, open system dynamics, and educational simulations.... |
| 151 | [`rdkit`](skills/rdkit/SKILL.md) | Cheminformatics toolkit for fine-grained molecular control. SMILES/SDF parsing, descriptors (MW, LogP, TPSA), fingerprints, substructure search, 2D/3D generation, similarity, reactions. For standard workflows with simpler interface, use ... |
| 152 | [`reactome-database`](skills/reactome-database/SKILL.md) | Query Reactome REST API for pathway analysis, enrichment, gene-pathway mapping, disease pathways, molecular interactions, expression analysis, for systems biology studies. |
| 153 | [`rowan`](skills/rowan/SKILL.md) | Cloud-based quantum chemistry platform with Python API. Preferred for computational chemistry workflows including pKa prediction, geometry optimization, conformer searching, molecular property calculations, protein-ligand docking (AutoDo... |
| 154 | [`scanpy`](skills/scanpy/SKILL.md) | Standard single-cell RNA-seq analysis pipeline. Use for QC, normalization, dimensionality reduction (PCA/UMAP/t-SNE), clustering, differential expression, and visualization. Best for exploratory scRNA-seq analysis with established workfl... |
| 155 | [`scholar-evaluation`](skills/scholar-evaluation/SKILL.md) | Systematically evaluate scholarly work using the ScholarEval framework, providing structured assessment across research quality dimensions including problem formulation, methodology, analysis, and writing with quantitative scoring and ac... |
| 156 | [`scientific-brainstorming`](skills/scientific-brainstorming/SKILL.md) | Creative research ideation and exploration. Use for open-ended brainstorming sessions, exploring interdisciplinary connections, challenging assumptions, or identifying research gaps. Best for early-stage research planning when you do not... |
| 157 | [`scientific-critical-thinking`](skills/scientific-critical-thinking/SKILL.md) | Evaluate scientific claims and evidence quality. Use for assessing experimental design validity, identifying biases and confounders, applying evidence grading frameworks (GRADE, Cochrane Risk of Bias), or teaching critical analysis. Best... |
| 158 | [`scientific-schematics`](skills/scientific-schematics/SKILL.md) | Create publication-quality scientific diagrams using Nano Banana 2 AI with smart iterative refinement. Uses Gemini 3.1 Pro Preview for quality review. Only regenerates if quality is below threshold for your document type. Specialized in ... |
| 159 | [`scientific-slides`](skills/scientific-slides/SKILL.md) | Build slide decks and presentations for research talks. Use this for making PowerPoint slides, conference presentations, seminar talks, research presentations, thesis defense slides, or any scientific talk. Provides slide structure, desi... |
| 160 | [`scientific-visualization`](skills/scientific-visualization/SKILL.md) | Meta-skill for publication-ready figures. Use when creating journal submission figures requiring multi-panel layouts, significance annotations, error bars, colorblind-safe palettes, and specific journal formatting (Nature, Science, Cell)... |
| 161 | [`scientific-writing`](skills/scientific-writing/SKILL.md) | Core skill for the deep research and writing tool. Write scientific manuscripts in full paragraphs (never bullet points). Use two-stage process with (1) section outlines with key points using research-lookup then (2) convert to flowing p... |
| 162 | [`scikit-bio`](skills/scikit-bio/SKILL.md) | Biological data toolkit. Sequence analysis, alignments, phylogenetic trees, diversity metrics (alpha/beta, UniFrac), ordination (PCoA), PERMANOVA, FASTA/Newick I/O, for microbiome analysis. |
| 163 | [`scikit-learn`](skills/scikit-learn/SKILL.md) | Machine learning in Python with scikit-learn. Use when working with supervised learning (classification, regression), unsupervised learning (clustering, dimensionality reduction), model evaluation, hyperparameter tuning, preprocessing, o... |
| 164 | [`scikit-survival`](skills/scikit-survival/SKILL.md) | Comprehensive toolkit for survival analysis and time-to-event modeling in Python using scikit-survival. Use this skill when working with censored survival data, performing time-to-event analysis, fitting Cox models, Random Survival Fores... |
| 165 | [`scvelo`](skills/scvelo/SKILL.md) | RNA velocity analysis with scVelo. Estimate cell state transitions from unspliced/spliced mRNA dynamics, infer trajectory directions, compute latent time, and identify driver genes in single-cell RNA-seq data. Complements Scanpy/scVI-too... |
| 166 | [`scvi-tools`](skills/scvi-tools/SKILL.md) | Deep generative models for single-cell omics. Use when you need probabilistic batch correction (scVI), transfer learning, differential expression with uncertainty, or multi-modal integration (TOTALVI, MultiVI). Best for advanced modeling... |
| 167 | [`seaborn`](skills/seaborn/SKILL.md) | Statistical visualization with pandas integration. Use for quick exploration of distributions, relationships, and categorical comparisons with attractive defaults. Best for box plots, violin plots, pair plots, heatmaps. Built on matplotl... |
| 168 | [`shap`](skills/shap/SKILL.md) | Model interpretability and explainability using SHAP (SHapley Additive exPlanations). Use this skill when explaining machine learning model predictions, computing feature importance, generating SHAP plots (waterfall, beeswarm, bar, scatt... |
| 169 | [`simpy`](skills/simpy/SKILL.md) | Process-based discrete-event simulation framework in Python. Use this skill when building simulations of systems with processes, queues, resources, and time-based events such as manufacturing systems, service operations, network traffic,... |
| 170 | [`skill-creator`](skills/skill-creator/SKILL.md) | Create new skills, modify and improve existing skills, and measure skill performance. Use when users want to create a skill from scratch, edit, or optimize an existing skill, run evals to test a skill, benchmark skill performance with va... |
| 171 | [`skills-list`](skills/skills-list/SKILL.md) | （中文）当用户询问“有哪些技能/查看技能/skills 列表”时，列出当前工作区已加载的 OpenCode skills（来自 .opencode/skills）。 |
| 172 | [`slack-gif-creator`](skills/slack-gif-creator/SKILL.md) | Knowledge and utilities for creating animated GIFs optimized for Slack. Provides constraints, validation tools, and animation concepts. Use when users request animated GIFs for Slack like "make me a GIF of X doing Y for Slack. |
| 173 | [`stable-baselines3`](skills/stable-baselines3/SKILL.md) | Production-ready reinforcement learning algorithms (PPO, SAC, DQN, TD3, DDPG, A2C) with scikit-learn-like API. Use for standard RL experiments, quick prototyping, and well-documented algorithm implementations. Best for single-agent RL wi... |
| 174 | [`statistical-analysis`](skills/statistical-analysis/SKILL.md) | Guided statistical analysis with test selection and reporting. Use when you need help choosing appropriate tests for your data, assumption checking, power analysis, and APA-formatted results. Best for academic research reporting, test se... |
| 175 | [`statsmodels`](skills/statsmodels/SKILL.md) | Statistical models library for Python. Use when you need specific model classes (OLS, GLM, mixed models, ARIMA) with detailed diagnostics, residuals, and inference. Best for econometrics, time series, rigorous inference with coefficient ... |
| 176 | [`string-database`](skills/string-database/SKILL.md) | Query STRING API for protein-protein interactions (59M proteins, 20B interactions). Network analysis, GO/KEGG enrichment, interaction discovery, 5000+ species, for systems biology. |
| 177 | [`sympy`](skills/sympy/SKILL.md) | Use this skill when working with symbolic mathematics in Python. This skill should be used for symbolic computation tasks including solving equations algebraically, performing calculus operations (derivatives, integrals, limits), manipul... |
| 178 | [`theme-factory`](skills/theme-factory/SKILL.md) | Toolkit for styling artifacts with a theme. These artifacts can be slides, docs, reportings, HTML landing pages, etc. There are 10 pre-set themes with colors/fonts that you can apply to any artifact that has been creating, or can generat... |
| 179 | [`tiledbvcf`](skills/tiledbvcf/SKILL.md) | Efficient storage and retrieval of genomic variant data using TileDB. Scalable VCF/BCF ingestion, incremental sample addition, compressed storage, parallel queries, and export capabilities for population genomics. |
| 180 | [`timesfm-forecasting`](skills/timesfm-forecasting/SKILL.md) | Zero-shot time series forecasting with Google's TimesFM foundation model. Use for any univariate time series (sales, sensors, energy, vitals, weather) without training a custom model. Supports CSV/DataFrame/array inputs with point foreca... |
| 181 | [`tool-runtime-pipeline`](skills/tool-runtime-pipeline/SKILL.md) | Design, review, or debug tool execution runtimes with input validation, hook integration, permission resolution, telemetry, structured results, and failure handling. Use when Codex needs to build or audit tool call pipelines, tool runner... |
| 182 | [`torch-geometric`](skills/torch-geometric/SKILL.md) | Graph Neural Networks (PyG). Node/graph classification, link prediction, GCN, GAT, GraphSAGE, heterogeneous graphs, molecular property prediction, for geometric deep learning. |
| 183 | [`torchdrug`](skills/torchdrug/SKILL.md) | PyTorch-native graph neural networks for molecules and proteins. Use when building custom GNN architectures for drug discovery, protein modeling, or knowledge graph reasoning. Best for custom model development, protein property predictio... |
| 184 | [`transformers`](skills/transformers/SKILL.md) | This skill should be used when working with pre-trained transformer models for natural language processing, computer vision, audio, or multimodal tasks. Use for text generation, classification, question answering, translation, summarizat... |
| 185 | [`treatment-plans`](skills/treatment-plans/SKILL.md) | Generate concise (3-4 page), focused medical treatment plans in LaTeX/PDF format for all clinical specialties. Supports general medical treatment, rehabilitation therapy, mental health care, chronic disease management, perioperative care... |
| 186 | [`umap-learn`](skills/umap-learn/SKILL.md) | UMAP dimensionality reduction. Fast nonlinear manifold learning for 2D/3D visualization, clustering preprocessing (HDBSCAN), supervised/parametric UMAP, for high-dimensional data. |
| 187 | [`uniprot-database`](skills/uniprot-database/SKILL.md) | Direct REST API access to UniProt. Protein searches, FASTA retrieval, ID mapping, Swiss-Prot/TrEMBL. For Python workflows with multiple databases, prefer bioservices (unified interface to 40+ services). Use this for direct HTTP/REST work... |
| 188 | [`usfiscaldata`](skills/usfiscaldata/SKILL.md) | Query the U.S. Treasury Fiscal Data API for federal financial data including national debt, government spending, revenue, interest rates, exchange rates, and savings bonds. Access 54 datasets and 182 data tables with no API key required.... |
| 189 | [`uspto-database`](skills/uspto-database/SKILL.md) | Access USPTO APIs for patent/trademark searches, examination history (PEDS), assignments, citations, office actions, TSDR, for IP analysis and prior art searches. |
| 190 | [`vaex`](skills/vaex/SKILL.md) | Use this skill for processing and analyzing large tabular datasets (billions of rows) that exceed available RAM. Vaex excels at out-of-core DataFrame operations, lazy evaluation, fast aggregations, efficient visualization of big data, an... |
| 191 | [`venue-templates`](skills/venue-templates/SKILL.md) | Access comprehensive LaTeX templates, formatting requirements, and submission guidelines for major scientific publication venues (Nature, Science, PLOS, IEEE, ACM), academic conferences (NeurIPS, ICML, CVPR, CHI), research posters, and g... |
| 192 | [`verification-agent`](skills/verification-agent/SKILL.md) | Design or operate adversarial verification agents that independently validate implementation work with command-backed evidence, strict read-only boundaries, and explicit PASS FAIL PARTIAL verdicts. Use when Codex needs a post-implementat... |
| 193 | [`web-artifacts-builder`](skills/web-artifacts-builder/SKILL.md) | Suite of tools for creating elaborate, multi-component claude.ai HTML artifacts using modern frontend web technologies (React, Tailwind CSS, shadcn/ui). Use for complex artifacts requiring state management, routing, or shadcn/ui componen... |
| 194 | [`webapp-testing`](skills/webapp-testing/SKILL.md) | Toolkit for interacting with and testing local web applications using Playwright. Supports verifying frontend functionality, debugging UI behavior, capturing browser screenshots, and viewing browser logs. |
| 195 | [`what-if-oracle`](skills/what-if-oracle/SKILL.md) | Run structured What-If scenario analysis with multi-branch possibility exploration. Use this skill when the user asks speculative questions like "what if...", "what would happen if...", "what are the possibilities", "explore scenarios", ... |
| 196 | [`xlsx`](skills/xlsx/SKILL.md) | Use this skill any time a spreadsheet file is the primary input or output. This means any task where the user wants to: open, read, edit, or fix an existing .xlsx, .xlsm, .csv, or .tsv file (e.g., adding columns, computing formulas, form... |
| 197 | [`zarr-python`](skills/zarr-python/SKILL.md) | Chunked N-D arrays for cloud storage. Compressed arrays, parallel I/O, S3/GCS integration, NumPy/Dask/Xarray compatible, for large-scale scientific computing pipelines. |
| 198 | [`zinc-database`](skills/zinc-database/SKILL.md) | Access ZINC (230M+ purchasable compounds). Search by ZINC ID/SMILES, similarity searches, 3D-ready structures for docking, analog discovery, for virtual screening and drug discovery. |

## License

本仓库采用 [Apache License 2.0](LICENSE)。
