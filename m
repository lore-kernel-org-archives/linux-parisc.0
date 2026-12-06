Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796561669;
	b=30XviRKWYc8o2Hv3+SgYF7r6yChc/+CZ1k1fme2gfQnjNzZQ/mdZZYTVKOycb4n7TM+x
	 FUcmfjaeuF4cgU8o72S3i8WIHG55GAdowHFHpwxVWANQb0XsuXR9BB7pQgZvvfoEnxbNK
	 V73TSgr07ds1B9ZsOxTayVZHhuoaQ7b0mV2fXCuacHv3Cblh2Upmpa7KnB/dDBoQrZ0q3
	 9RMLmn1oy76GSPYHc4CODu4YtkHGwrSY4hJERnX9NxXDwZjGi5zGXrWdn0+1rU2Czkc8w
	 tY+gkye6oGvhS84cTdHbj/S2OqDZfiaulUrf9ACZ4i/zBmT8X8oatPYErWF2ikjOy5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796561669;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=bUtr7LPclqNlXybGf1owM2SVb28rEZ+quC/A8nUakPk=;
	b=EoateYBfOaZgIBuNq15LIZ989Cu7K9srRuXK2fqpIZx5EYZfg1mEdUERXoWnT+tyARMm
	 P6dgSnb298+Xd+Bh3j9sz6ughzlvhvKMBOP+4ljXx8DZAQrvdDAgAomFrQV+uNtVOm4/w
	 Ey/j1KH5THqBj73MYBXj7+MC/LaDTlD1uvwGXibi1B2rRmEmFFTjd5Pi9FYcUGGoQwzid
	 38966p98l+4bQa/LdjeDeUj6F4Kz+cS/S77qRqWkyInEDq3PT1dEGnfat5c6+936SuGFS
	 xiZuo1vkeybce2jOOC5vp2oQGgu4uWeEq0vs6AuuizbLfh7wHN+aO0drXThZQFywJ/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Mg/LidoY";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55C2A606A31F;
	Sun,  6 Dec 2026 12:54:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mg/LidoY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1848F1F0092B;
	Sun,  6 Dec 2026 12:54:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796561669;
	bh=bUtr7LPclqNlXybGf1owM2SVb28rEZ+quC/A8nUakPk=;
	h=Date:From:To:Cc:Subject;
	b=Mg/LidoY+2klexiN2Z0bKUSuH22TNYqjq8BHtcRk0ljJvm8LjDeZBQnn9GMZvWZDH
	 wfHtMNZU0QCwi27METfhevZOsiDa9+0X8PWHD28tpEVKseuj/WzWOmQ4vW0v2Qrcch
	 4mzD46gHLY5GffzzVrgGqMcReg0n823WKfquk189X60dsovWQWa6RGNHuIVgsuVkt9
	 DTCGmrUN/fEy5hHKUcbroLHTpj7LdKhmXSOHNYLYhq/jiTukDKl90NdpIkU11DYUzR
	 xG7dT68PXiNNBaxOuJYQrC3L8rBKo36/AqA9T1jeJA4tRNToec59oWb9Ct+NzqnGRy
	 +DKev/BvM2qog==
Date: Sun, 6 Dec 2026 13:54:24 +0100
From: Helge Deller <deller@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>,
	linux-kernel@vger.kernel.org, linux-parisc@vger.kernel.org,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	John David Anglin <dave.anglin@bell.net>
Cc: Matt Turner <mattst88@gmail.com>,
	Zhang Jiao <zhangjiao2@cmss.chinamobile.com>
Subject: [GIT PULL] parisc architecture fixes and updates for v7.4-rc6
Message-ID: <axVbALKY8oOkoSw0@p100>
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

please pull a few small fixes for parisc architecture which fix issues with
__get_user() and boot, and prevent lockdep and tracing warnings.
All fixes are tagged for stable series.

Thanks!
Helge

----------------------------------------------------------------
The following changes since commit b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f:

  Linux 7.4-rc4 (2026-11-22 14:57:40 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/deller/parisc-linux.git tags/parisc-for-7.4-rc6

for you to fetch changes up to 5b354368e9b4a0219a4c7585387048974e3627e1:

  parisc: Don't sleep with pdc_lock held when taking down a CPU (2026-12-05 06:44:29 +0100)

----------------------------------------------------------------
parisc architecture fixes for kernel v7.4-rc6:

- Fix side-effects in the __get_user() macro triggered by e.g. a
  post-increment which broke select()/pselect6() on a 64-bit kernel.
- Fix potential boot issue due to non-page aligned BSS section.
- Fix various lockdep and tracing issue.
- Fix wrong EISA ressource flags

----------------------------------------------------------------
John David Anglin (1):
      parisc: uaccess: Avoid double evaluation of ptr in __get_user()

Matt Turner (6):
      parisc: align the boot wrapper's page-aligned BSS
      parisc: Let RCU watch interrupts taken from idle
      parisc: unwind: Stop at interruptions from user space
      parisc: Use inc_irq_stat() for the FP assist and unaligned counters
      parisc: Don't enable interrupts in ipi_interrupt()
      parisc: Don't sleep with pdc_lock held when taking down a CPU

Zhang Jiao (1):
      parisc: fix incorrect resource flags assignment in eisa_probe()

 arch/parisc/boot/compressed/vmlinux.lds.S |  3 +++
 arch/parisc/include/asm/uaccess.h         |  5 +++--
 arch/parisc/kernel/irq.c                  |  4 ++--
 arch/parisc/kernel/smp.c                  | 11 ++---------
 arch/parisc/kernel/traps.c                |  2 +-
 arch/parisc/kernel/unaligned.c            |  2 +-
 arch/parisc/kernel/unwind.c               | 17 +++++++++++++++++
 drivers/parisc/eisa.c                     |  2 +-
 8 files changed, 30 insertions(+), 16 deletions(-)
