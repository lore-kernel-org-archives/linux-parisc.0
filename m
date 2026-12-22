Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970831;
	b=PekOP09lwmAFTgMroDMQDU3r2CYsEb5BJPxQm6aZ8TqdWLfRilV9uWgWizskW6kfnIfy
	 H6RfSXeQ924GNEBx5fF46MXXzAkSPQnqFH7ukgz4aLuMBSecbnYspVD2U06YM0HGx+pUQ
	 7i++LbjEiCg1NajoBFDWjzU8PY//1+BDVA9wFUk1UBdjHZrHV2YiEydlW7W8lTBgmvRpa
	 vB3f8vYleS3y1IS6SraL92spCvYXvIPcrjFGNbx3lqDvFJdmgvWbdNYn5I9WGp1UAJjVj
	 d83yobARKXTf8zcwiWzyRwNe/niC3IDOhow+vNSj7BBcQf8qwPTKSVRdSK6Nnkpa5OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=xxRsW/Qdh0Zp5g0h8kMYhQLHhftyI+6MukUc6T3AWQE=;
	b=hR+o/YkBtMNlFTUZUNPnlkBBqgeQGhbFpvfQUHb5juHCOkZYAjQoP50ilcPJhjT2J61N
	 mSdxO+0j9XPzz6r3dcUazhUor1j79ne3FbAu0JqbnQk4kQrGx42aY05ry4AiFgEMJMQf7
	 fNX/emmAQocjOk1fDBtk8zcp8y475mktG95KN/5x9kxH3a5ilspNpuVv1hN3y5S6yukj7
	 bq1N51l4ytmHx+r8I4gQI/7oVI21Ivm0Kc7eIrMgIQR0z2fdCkZrS/Xt8RN/gXBVHA2ei
	 ImQUuf6S22aLQG2xRYD9+VO0nAc/kfVsE0Lr/wXx2EBr9wDYcvDO2guB530HmF1qT0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BGDDQVgX;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3877606A336
	for <linux-parisc@vger.kernel.org>; Tue, 22 Dec 2026 20:20:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3877606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BGDDQVgX
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b903d98bf6so11963997b3.0
        for <linux-parisc@vger.kernel.org>; Tue, 22 Dec 2026 12:20:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970830; x=1798575630; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xxRsW/Qdh0Zp5g0h8kMYhQLHhftyI+6MukUc6T3AWQE=;
        b=BGDDQVgXiL9KLQg+FxWF+ta3m1QBsStHvn8m/unwP4NyzJOBYQsIBgLW2z2pkjhird
         RdhkH+aQZ+vKIudK2WTaSEVw2zOlxfl+PhzudfASIc0JsTDRuuTswWJu5gxyA+vhk54/
         +MGxDFmJijHxZYI7ehvjc7UiFHspo66LPUYrbpSbbBtGjV9i/JxTGGIaoF2jHWVcYbBy
         GIvvp3GDcH2AP3PFjozL2Xplp9KGuSMpqdLOlugkOtDdBGXGiY4WCoL2UypfvM5Zhiw3
         dalmgUf3fFJ3sRUlk2/gGbYzLvhvdestn7D5vmNjhV9HS1CQoL7XHBuHvLJGSgSBE+A7
         tJag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970830; x=1798575630;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xxRsW/Qdh0Zp5g0h8kMYhQLHhftyI+6MukUc6T3AWQE=;
        b=m3eXRF9XBZ6RbD9iUpc110IO6b2/iLYKOkydp/o24DPEeLdL9HZZs9W5BEc4xeGCAk
         shSWqZUwPoCYrsebcxciIihA/F6vRGEygO2vznIaVMsGxo+ie46G/5Zfkx6he3FHhQT+
         gOxxPHq5s8AWkee2j1F8ZlrHGf7aw9QDDlwUypqaV2TlqGmzTCzL56D5HQGjkI2wVKrx
         wZ7SYEUs9D/Xji6xi4FjfI8g8i8zQe7fNkWsF3hQqLqODESJTjA8gQxdBVyEx+pntud8
         GGMiADFSGJx8kTXNcIUaUZAhHkHXgZNoXiyVURQ+qP3PYZu9o7DbyyI9lBjhs4UtPr9m
         fyaA==
X-Forwarded-Encrypted: i=1; AL+hErG0P3j4A2Cr703Ta0JAFihi0/9y2QehqtvXTjo0ZPX0LYMLuDN22pvES316Q/xePhi+XoSy79Ss6FLMU+g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGY86Yld+RsU+lr8VR0QG3kRVNkBnkwHXC5prGeVBH1sALSDicP
	Y4ASXvDbdx3tcMmRYlZcxMX2yKs5Sz66rfAfiLgZV6RhXeV3C0iZd3PB
X-Gm-Gg: AZFdTZftmrCfJdRQGIs5Q2YORft7X5AgSRbR/jIss71HH2PddZYnxyI5+pnV9UsEbtE
	rjRsM5xjIBVv32OwfpzYqkZ0ysUEOAq7/qI0Jxo/JVwmKyDKBZDRBW+SI1gnAjl32WWW7lRONUr
	QBh6YzQufCoG/VOSB4Y/5GmMXPOUyIIxsXaJR6adXcVZKhB4kkzfD6iK8VXM02Pyg7ilmr7J+vW
	cMycHJVgX4inZk7kaypXuN1A5Jn2QOuv3HwH/EWeRo14IP8dOrynJdUnzWJITh/aSmp6XYA1MK8
	+RF41zN9di3mUju5X/tsElMCbb3NxzZgkGn1EW9mCxjb8u9oLw8+5C/sGcYoFzrJjkRLMfiyE70
	GwKqkkZ1VUkV2PZPlQZ//8oMM9mP6WKgz8JB4O3kuXW7LQ5PXF176Kg3VqxEGy6JgTfVEtJ+an0
	k6ilgUDDsoQdB/QTatQeOQlssqAfmGSFtSz5+tMdLBnY7ux9xtbUe/BZ3g8f4fimNiAIM2Rpqbz
	c81rE55+nHqAgIkefRmuznx0UI7dkMObqCNpdE2RJPU7YVKrD/dZR49HOPYNRoN6pNPolb+JNbX
	g5XQ5I2j988Gf5fI1IT0btOl2ZgdyOmtecOaoFrWBrh1AxrLihd75JG/2lFHA4rfrLUfGvcy3xa
	zbTiI/0b76BPxX5P6gfjEGs17ofUZ6vBSEnLcCRwj3wqDc36v49ReBhhSZpP55vA=
X-Received: by 2002:a05:690c:c115:b0:8b3:4b5d:b27e with SMTP id 00721157ae682-8b9192e4586mr8634867b3.97.1797970829612;
        Tue, 22 Dec 2026 12:20:29 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681e24219a8sm4071769d50.21.2026.12.22.12.20.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:20:28 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Tue, 22 Dec 2026 15:20:27 -0500
From: Matt Turner <mattst88@gmail.com>
Subject: [PATCH RFC 0/5] parisc, drm/radeon: make GTT buffers coherent on
 PA-RISC
Date: Tue, 22 Dec 2026 15:20:26 -0500
Message-Id: <20261222-b4-parisc-radeon-coherency-v1-0-116577b78bd9@gmail.com>
X-Mailing-List: linux-parisc@vger.kernel.org
List-Id: <linux-parisc.vger.kernel.org>
List-Post: <mailto:linux-parisc@vger.kernel.org>
List-Help: <mailto:linux-parisc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-parisc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-parisc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-parisc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyMD3SQT3YLEosziZN2ixJTU/Dzd5PyM1KLUvORKXRMDM5CyVFNzQxM
 loAEFRalpmRVgw6OVgtyclWJrawG75fe5cQAAAA==
X-Change-ID: 20261220-b4-parisc-radeon-coherency-4062026e5714
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-parisc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3601; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=CW2Cpb0P8aMqgaJvmaX6uxsKH32ohW1LeBDsmyxSGIU=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bnetCNu4h13d+pHeIb+s+df/P5LakvP1V+N71kfL2
 c6obXRL7pjIwiDGxWAppsgSt16RZVbbjqU+p6V/wcxhZQIZIi3SwAAELAx8uYl5pUY6Rnqm2oZ6
 hkCGjhEDF6cATHXnN4Y/HF36Nr88+w9Nm3/VXzY2vi1KZdLdMPmGd3VvNz/c9eKeDSPDSfHXvhk
 tLed6zmfpGjJEMN8ozBQTePfMq+bnHMva94d4AQ==
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

With these patches, a Radeon HD 4650 AGP (RV730) works in my HP C8000
with Mesa's r600 driver. Without them, radeon fails its ring test.

On PA-RISC, DMA snoops the data cache at the address a page has in the
kernel's linear map. The caches on PA8800 and PA8900 are virtually
indexed, so if the CPU accesses the page through a vmap or a userspace
mapping, its data can be in cache lines that the GPU doesn't snoop. TTM
and radeon use both kinds of mapping for GTT buffers.

Patch 1 turns off write-combined GTT, because the GPU hangs on the first
draw with it. Patch 2 makes the kernel write the ring and IBs through
the linear map. Patches 3 and 4 flush the userspace mappings of every
GTT BO in a command stream. For BOs the GPU only reads, patch 5 flushes
only the pages userspace has written.

I'm posting this as an RFC because I'm not sure about the approach:

- Should this be in TTM or the DMA layer instead of radeon?
  ttm_bo_kmap() could return the linear map address for contiguous
  cached pages, and the flush could be an arch hook instead of an
  #ifdef CONFIG_PARISC.

- The flush happens only when a command stream is submitted. If
  userspace reads a BO while the GPU is still writing to it, the cache
  lines it loads go stale. Do we also need to flush before the CPU reads
  the results, for example after the GEM wait ioctl?

- Would it be better to map GTT BOs uncached into userspace on parisc?
  I haven't tried it, so I don't know what it costs.

- Patch 3 clears _PAGE_DIRTY under the PTE lock, but the TLB miss
  handlers don't take that lock unless CONFIG_TLB_PTLOCK=y. A miss on
  another CPU can leave a dirty TLB entry for a clean PTE, and we then
  miss a flush. Is that acceptable, or should this depend on
  CONFIG_TLB_PTLOCK? On the C8000 that option made no measurable
  difference with one thread, but TLB misses took 6 to 7 times as long
  with four threads in one process.

Userptr BOs and BOs mapped through a dma-buf are not flushed. Mesa's
r600 driver doesn't expose userptr on big-endian.

The series applies on its own, but a C8000 also needs "parisc: iommu:
fixes for large mappings and IOVA exhaustion", "drm/radeon: bug fixes
found on an HP C8000" and big-endian fixes for Mesa's r600 driver. With
those, my GPU reset series and a patch that clears new VRAM buffers, a
full piglit run had 11652 passes, 6 warnings and no failures. The
warnings are all from ext_framebuffer_multisample_blit_scaled. With only
patches 1 and 2 of this series, texwrap and fbo-generatemipmap-formats
fail.

I used Claude to write these patches.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
Matt Turner (5):
      drm: disable write-combined GTT memory on parisc
      drm/radeon: make ring and IB writes visible to the GPU on parisc
      parisc: add flush_mapping_user_aliases()
      drm/radeon: flush userspace aliases of GTT BOs in each command stream
      drm/radeon: flush only written pages of GPU-read GTT BOs

 arch/parisc/include/asm/cacheflush.h   |  3 ++
 arch/parisc/kernel/cache.c             | 65 +++++++++++++++++++++++++++++
 drivers/gpu/drm/radeon/radeon_cs.c     |  4 ++
 drivers/gpu/drm/radeon/radeon_object.c | 75 ++++++++++++++++++++++++++++++++--
 drivers/gpu/drm/radeon/radeon_object.h |  6 +++
 include/drm/drm_cache.h                |  8 ++++
 6 files changed, 157 insertions(+), 4 deletions(-)
---
base-commit: 1fe77ae4352dad3841cca7eba06b14d7e08d4147
change-id: 20261220-b4-parisc-radeon-coherency-4062026e5714

Best regards,
-- 
Matt Turner <mattst88@gmail.com>

