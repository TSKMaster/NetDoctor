# NetDoctor

## Project Vision

**Version:** 2.0

---

# Vision

NetDoctor is a portable Network Inventory and Diagnostic Toolkit built on MikroTik RouterOS.

The project transforms a standard MikroTik router into a dedicated field engineering tool capable of discovering, documenting and diagnosing customer networks without requiring additional software or permanent infrastructure.

The primary objective is to give a network engineer a complete understanding of a customer site within minutes.

Unlike traditional monitoring systems, NetDoctor is designed for on-site diagnostics.

The engineer only needs:

* MikroTik RB960PGS
* Laptop
* WinBox or Web Browser
* One or two Ethernet cables

No Internet connection is required.

No software installation is required on the laptop.

The MikroTik performs all diagnostics.

The laptop is used only for configuration, visualization and permanent storage of collected data.

---

# Core Philosophy

NetDoctor is not intended to replace enterprise monitoring systems.

Instead, it acts as a portable service tool that allows an engineer to:

* discover an unknown network,
* create a digital inventory,
* compare future scans,
* detect unexpected changes,
* diagnose common network problems,
* generate clear reports.

The first objective is understanding the network.

Diagnostics are built on top of that understanding.

---

# Project Goals

The project has two equally important responsibilities.

## 1. Network Inventory

Create a complete digital inventory (Baseline) of every customer site.

The inventory becomes the reference for all future maintenance.

## 2. Network Diagnostics

Compare the current state of the network against the stored baseline and detect problems or unexpected changes.

---

# MVP Strategy

The project intentionally starts with inventory rather than diagnostics.

Reason:

Without knowing how a network is supposed to look, most diagnostic information has limited value.

Therefore the MVP focuses on creating reliable Baselines.

Diagnostics are introduced only after this foundation exists.

---

# Hardware

Current platform:

* MikroTik RB960PGS (hEX PoE)

Future versions should remain compatible with other RouterOS devices whenever practical.

---

# Required Equipment

The complete toolkit consists of:

* MikroTik RB960PGS
* Laptop
* Ethernet patch cables

Nothing else is required.

---

# Operating Modes

## Passive Scan

Default mode.

The router connects to the local network without modifying its configuration.

Used for:

* Inventory
* Device discovery
* DHCP detection
* Broadcast analysis
* ARP analysis
* Interface monitoring
* IP conflict detection

---

## Inline Analysis

Future feature.

The router is connected between the customer network and the upstream network.

Provides deeper traffic analysis.

---

## Mirror / SPAN Analysis

Future feature.

The router receives mirrored traffic from a managed switch.

Allows advanced passive inspection.

---

# System Architecture

The project is intentionally divided into two parts.

## MikroTik Responsibilities

The MikroTik is the diagnostic appliance.

Responsibilities:

* Network scanning
* Device discovery
* Data collection
* Diagnostics
* Report generation
* Comparison engine
* Temporary storage during execution

No permanent customer database is stored on the router.

---

## Laptop Responsibilities

The laptop stores all permanent project data.

Responsibilities:

* Customer database
* Baselines
* Historical reports
* Device annotations
* Exported files

Replacing the MikroTik should never result in losing customer information.

---

# Baseline Collection

Baseline Collection is the first milestone of the project.

Every customer site receives its own digital inventory.

Workflow:

1. Connect NetDoctor to the isolated customer network.
2. Select **Create Baseline**.
3. Enter the site name.
4. Specify one or more IP ranges.
5. Start scanning.
6. Review discovered devices.
7. Export baseline to the laptop.

Example scan:

172.22.1.1 - 172.22.14.254

The scanner should support multiple subnets during a single operation.

---

# Information Collected

Each discovered device should include as much information as possible.

Preferred fields:

* IP Address
* MAC Address
* Vendor (OUI)
* Hostname
* Device Type (when identifiable)
* First Seen timestamp

Future versions may collect additional metadata.

---

# Device Identity

The MAC address is considered the primary identifier.

IP addresses are considered secondary information.

A changed IP address does not indicate a new device.

Comparison priority:

1. MAC Address
2. Vendor
3. Hostname
4. IP Address

---

# Customer Profiles

Each customer site has its own profile.

Example:

Objects/

Store-01/

Office/

Warehouse/

Each profile contains:

* Baseline
* Historical reports
* Device annotations
* Site metadata

---

# Device Annotation

After the initial inventory, the engineer can assign friendly names.

Examples:

* Cash Register
* Reception PC
* Office Switch
* Access Point
* Camera 07
* NVR

Future reports should display friendly names whenever available.

---

# Baseline Comparison

Every future scan compares the current network against the stored baseline.

The comparison detects:

* New devices
* Removed devices
* IP changes
* Unknown vendors
* Duplicate IP addresses
* Unexpected DHCP servers

The goal is to immediately understand what changed since the previous visit.

---

# Software Architecture

The project follows a modular architecture.

Each feature is implemented as an independent module.

Example:

/scripts

modules/

baseline.rsc

devices.rsc

dhcp.rsc

ip-conflicts.rsc

interfaces.rsc

arp.rsc

broadcast.rsc

summary.rsc

Each module performs exactly one responsibility.

The Full Scan module orchestrates all other modules and combines their results.

---

# MVP Features (Phase 1)

## Baseline Collection

Create digital inventories.

---

## Network Discovery

Discover all reachable devices.

---

## Device Identification

Collect:

* IP
* MAC
* Vendor
* Hostname

---

## Baseline Export

Export inventory to the laptop.

Suggested formats:

* JSON
* TXT

Future:

* HTML

---

## Customer Profiles

Create a dedicated profile for every customer site.

---

## Device Annotation

Assign readable names to discovered devices.

---

# Phase 2 Features

* Baseline Comparison
* Change Detection
* Historical Reports
* Unknown Device Detection
* Vendor Statistics

---

# Phase 3 Features

## DHCP Detection

Detect all DHCP servers.

---

## IP Conflict Detection

Detect duplicate IP usage.

---

## Interface Diagnostics

Collect:

* Link Status
* Speed
* Duplex
* RX Errors
* TX Errors
* CRC Errors
* Link Flapping

---

## Broadcast Analysis

Detect excessive broadcast traffic.

---

## ARP Analysis

Analyze ARP behavior.

Detect suspicious activity.

---

## Network Health Score

Generate an overall network health indicator.

The score is based on detected issues and provides a quick overview of the site's condition.

---

## Expert Recommendations

Every detected issue should include:

* Description
* Possible causes
* Recommended actions

Example:

Issue:

Second DHCP server detected.

Possible causes:

* Consumer router connected to LAN.
* DHCP enabled on replacement equipment.
* Misconfigured access point.

Recommended actions:

1. Identify the device by MAC address.
2. Locate the device.
3. Disable the unnecessary DHCP service.

---

# Future Features

* Telegram report delivery
* Lightweight Web UI
* Historical analytics
* Vendor database improvements
* Automatic report comparison
* Configuration backup integration
* VLAN discovery
* LLDP/CDP discovery
* Network topology visualization

---

# Non-Goals

The initial versions will NOT:

* Modify customer equipment.
* Automatically repair network problems.
* Replace enterprise monitoring systems.
* Capture all network traffic while operating in Passive mode.
* Determine the exact physical location of faults.

---

# Success Criteria

NetDoctor is considered successful when an engineer can arrive at an unfamiliar customer site, connect a single MikroTik router, create a complete digital inventory of the network, store it as a permanent baseline, compare future scans against that baseline, identify unexpected changes and common network issues, and generate clear, actionable reports without installing any additional software or modifying the customer's infrastructure.

The engineer should be able to understand the state of the customer network within a few minutes using only the MikroTik, a laptop and Ethernet cables.
