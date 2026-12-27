Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798395925;
	b=EZjTS7RaqPQxeJDqH0Upbv1Po25ba/iW/BCNzCKQ+Xz30WQkbFUtaUPCvfU69CQDByYN
	 INlDn/4M8Y40A3TsWSkINuC9VGSATyWRG2YK/a4JLMyp/Aey3ZobSh6+9O9ICll1qSoUd
	 4mE91fxoBz7ByBKo1xcuHrJOs9K+bREpVGz3R0mfsplBfpaHGR6IHrktGXYU+hFM0tVj8
	 uj1t2UPT/L23fKJy/aBsNJ0pKq8QCxClftGDoe+rHJb7GXGqs0Tw/xbCOV6R0dKDOQ/Ek
	 kzbbSkKOBQmFFzUGy6EkIk9FAG2FlajqtxLZBkNuAlFkV8t1gYmjrUOKd04GaSR+6Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798395925;
	h=Received:DKIM-Signature:Date:From:To:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition;
	bh=DpeZRjH17icrwfsZ5CVN39/0TZCeQsz4D7Pq2pF+xhU=;
	b=xdRcvxG4i0Po8rHJhaL5LEXzbVkWd70nqxOxnsngLZn+khWfQDFgTibcjnj7Nbr9u1TC
	 ji3BswzcDIdQ9SmeP3acoiIBrQnrAJ19dt00SFTrLJbEabVn5dPADWLEIg/4UhyAaTcqH
	 QlVNn2251/lgGGwX8q1HAJxBE+LwU1Gdx/+q2BuKN0rVflaoUTaVPgKlPcF/0tfImiWxP
	 TugaPvpLbYTXBEUDtxkgFwjswlTPgmPEfy8pMcLcLqTdMUKfMh85rlu94Bd4qsj1Pw0+7
	 gBzVEMqje4RrHxF/vsqhzsEntQOhvSFdXg8/D8SK2GOKoCASR2YLUhGFhAanh5kh63g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EEt3lp+a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79B9B606A31A
	for <linux-parisc@vger.kernel.org>; Sun, 27 Dec 2026 18:25:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EEt3lp+a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED3B51F000D9;
	Sun, 27 Dec 2026 18:25:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798395925;
	bh=DpeZRjH17icrwfsZ5CVN39/0TZCeQsz4D7Pq2pF+xhU=;
	h=Date:From:To:Subject;
	b=EEt3lp+apgUnXcNvewSedSgohO6H0784gVnHpSVzQnEeFuORhOD3hRmNdmh9iBiEp
	 jQXXQuqwqnyxFEwrmmap/SrqPr6SBlELnR5JM/Gk5/CqtKRHrqwgMkyQupn9+K0A0Q
	 WvuNafI1nIKW4V58pwIQhxaQ5C+qNlZ8q1RC5DhMfeF0lSFAcq/iNMkDhvZ0/H943y
	 YcMmy9a7VoWp6Zgf01i8jqmNguoVWk+fFGuPPRqmNVRb/IXtjNixvdkN7qH7F2Gs/2
	 +2MzqDaxy+sn0fXcvN43+EFqlm7D6I3MGDLu+FKHMgOVb07ObAjY8B9LeECfpHDQ0Z
	 i/KnqNw1///kQ==
Date: Sun, 27 Dec 2026 19:25:21 +0100
From: Helge Deller <deller@kernel.org>
To: linux-parisc@vger.kernel.org,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	John David Anglin <dave.anglin@bell.net>,
	Matt Turner <mattst88@gmail.com>
Subject: [GIT PULL] parisc architecture fixes and updates for v7.5-rc1
Message-ID: <azFYEXqpYIYzXbLr@p100>
X-Mailing-List: linux-parisc@vger.kernel.org
List-Id: <linux-parisc.vger.kernel.org>
List-Post: <mailto:linux-parisc@vger.kernel.org>
List-Help: <mailto:linux-parisc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-parisc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-parisc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-parisc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi Linus,

please pull the changes for the parisc architecture for 7.5-rc1:

Matt Turner contributed many really cool things this time. He fixed the clock
synchronization issues we faced with the last few kernels, he added support for
performance counters on the latest CPU generation, and he found the
undocumented bit in the IOMMU which will probaly allow us (after more than 20
years) to support the AGP graphics card in the C8000 workstation.  John David
Anglin fixed an issue which prevented programs with small stacks to start (on
stack-grows-upwards architectures) and Zhang Jiao and Anh Nguyen Hoang
provided patches to improve locking of the IOSAPIC and fixups in failure
paths.

Thanks!
Helge

----------------------------------------------------------------
The following changes since commit 292ac9b693fa0ccb541abb54c60a8507507ce364:

  Linux 7.4-rc6 (2026-12-06 14:33:56 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/deller/parisc-linux.git tags/parisc-for-7.5-rc1

for you to fetch changes up to 02702a0c189ee62dce3108402e6567663a6b5e4e:

  parisc: Drop 64-bit csum_ipv6_magic() inline assembly variant (2026-12-23 14:05:06 +0100)

----------------------------------------------------------------
parisc architecture fixes and updates for kernel v7.5-rc1:

- Fix clock issues by synchronizing cr16 across CPUs on SMP
- Add performance counters for PA8800/PA8900 CPUs
- Fix HPMC (crash) handler on SMP kernels
- Clear undocumented ROPE_CFG bit 2 on Pluto to DMA for AGP graphic card
- Fix IOMMU mappings of more than BITS_PER_LONG IOVA pages
- Handle allocation failures in arch_dma_alloc()
- Fix start of programs with small stacks on CONFIG_STACK_GROWSUP
  architectures
- Fix locking in iosapic_unmask_irq()
- Fix NULL pointer dereference in ccio_cujo20_fixup()
- Drop 64-bit csum_ipv6_magic() inline assembly variant

----------------------------------------------------------------
Anh Nguyen Hoang (1):
      parisc: pci-dma: Handle allocation failures in arch_dma_alloc()

John David Anglin (1):
      fs/exec: Fix off-by-one stack expansion overshoot on CONFIG_STACK_GROWSUP

Matt Turner (22):
      parisc: Load the CPU number with ldw in the TOC handler
      parisc: Fix the HPMC handler stack on SMP kernels
      parisc: Let only one CPU run the HPMC handler
      parisc: Pass the fifth PDC argument in a register in the HPMC handler
      parisc: Skip the IODC console init in the HPMC handler on 64-bit
      parisc: Print the parisc_terminate() report on nbcon consoles
      parisc: perf: swap the PCX-U and PCX-W RDR tables
      parisc: perf: add an RDR table for PCX-W2 (PA-8700)
      parisc: perf: add PA-8800/PA-8900 RDR and DR2 access
      parisc: perf: program the PA-8800/PA-8900 counters
      parisc: perf: add a perf events PMU for PA-8800/PA-8900
      parisc: perf: add PA-8800/PA-8900 event sets and an instruction filter
      parisc: perf: add PA-8800/PA-8900 memory and branch events
      parisc: Synchronize cr16 across CPUs on SMP
      parisc: sba_iommu: clear undocumented ROPE_CFG bit 2 on Pluto
      parisc: sba_iommu: fix mappings of more than BITS_PER_LONG IOVA pages
      parisc: iommu-helpers: let iommu_coalesce_chunks() fail
      parisc: sba_iommu: return errors when out of IOVA space
      parisc: sba_iommu: move sba_alloc_range() below sba_free_range()
      parisc: sba_iommu: release delayed frees before failing a mapping
      parisc: ccio-dma: return errors when out of IOVA space
      parisc: Drop 64-bit csum_ipv6_magic() inline assembly variant

Zhang Jiao (2):
      parisc: fix race in iosapic_unmask_irq() missing spinlock
      parisc: fix NULL pointer dereference in ccio_cujo20_fixup()

 arch/parisc/include/asm/checksum.h   |  29 +-
 arch/parisc/include/asm/ropes.h      |   1 +
 arch/parisc/kernel/Makefile          |   5 +-
 arch/parisc/kernel/hpmc.S            |  56 +++-
 arch/parisc/kernel/pci-dma.c         |  12 +-
 arch/parisc/kernel/perf.c            |  88 +++++-
 arch/parisc/kernel/perf_asm.S        | 163 ++++++++++
 arch/parisc/kernel/perf_event_mako.c | 586 +++++++++++++++++++++++++++++++++++
 arch/parisc/kernel/perf_mako.c       | 565 +++++++++++++++++++++++++++++++++
 arch/parisc/kernel/perf_mako.h       |  88 ++++++
 arch/parisc/kernel/perf_mako_image.h | 208 +++++++++++++
 arch/parisc/kernel/time.c            | 238 +++++++++++++-
 arch/parisc/kernel/toc_asm.S         |   2 +-
 arch/parisc/kernel/traps.c           |   6 +
 drivers/parisc/ccio-dma.c            |  54 +++-
 drivers/parisc/iommu-helpers.h       |  29 +-
 drivers/parisc/iosapic.c             |   3 +
 drivers/parisc/sba_iommu.c           | 193 ++++++++----
 fs/exec.c                            |   3 +-
 19 files changed, 2190 insertions(+), 139 deletions(-)
 create mode 100644 arch/parisc/kernel/perf_event_mako.c
 create mode 100644 arch/parisc/kernel/perf_mako.c
 create mode 100644 arch/parisc/kernel/perf_mako.h
 create mode 100644 arch/parisc/kernel/perf_mako_image.h
