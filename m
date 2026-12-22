Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970834;
	b=r2OwvBXtE6Spyip6uZ++DwbDw8j1xy6BArLRQQQeG/Asq62jp7NmbwK+BAx5EjQlu0hJ
	 bet34vCzEsCkMtbe1+xP+gJYbXUtuU8r6xvlISSWIH9qLOfgZP9ADkeeoWfe7409IfkkL
	 EJe7ODx0Dhug1FKpfrRrK3MJsmcrEog9pDJJ4Vztd9r0kIkH5/A+lGjSAbIj5MM4aAjqi
	 9mSkFPH6tjbu1faqTKoL4u+OrTAbjDGW0ZvVdTi06/YHJVcVb6cwYSLAlRuuvUqqWnv5Z
	 cLEaxhga7kXtggbNfbfBqlY8TLZXWuqqhjM+6dyM/4UKOEeXfqtHh+0HLLup4T/BsYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=tceDgsajgWYirHKaTcPuakxzwhx7P7MfrNzKCOqarUw=;
	b=YtarqWqUeaYNsx6S2BvMEqnoiMGDPUl9KQOqxRAU5ccLtO8anxg+YGSPxcbrk2McUCGh
	 QUC8GZe2d1dde3jLqzO5m21ipHY1vylCM5uqBEzBcNKODnPIGvfwJ39Vqzn7G3LJ3uOdM
	 2oU1DlI2/EY1iwefRIxYy2UVgiM/2j2midKmNY7IvpAa+13+uSczh/rmZI8WSurR687iL
	 qmSgWUGvLJvhg7sbVG5xwOycH2hwNWSZ3maRJt1cCIrA8us6Sbz+9d/kiTTjKUZUOZ+mU
	 V3dxRRUURnGbPGmgumCqpo7qTFSZR3Z0OmpucMBJpgMfpbQmM09PL7DuLp7ZgmIqvNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gp30EeHu;
	arc=none smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ED51606A33E
	for <linux-parisc@vger.kernel.org>; Tue, 22 Dec 2026 20:20:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ED51606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gp30EeHu
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-6820c83584cso1136499d50.1
        for <linux-parisc@vger.kernel.org>; Tue, 22 Dec 2026 12:20:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970833; x=1798575633; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tceDgsajgWYirHKaTcPuakxzwhx7P7MfrNzKCOqarUw=;
        b=Gp30EeHuCNfu1u1mwfymzSwPz0caNOhmbVohpTv8vMU3AyX2kar0yJTIK6bFES+sZS
         hgjKmw+4qHR2a913MjLfcWO/eCsfiAOULY4KfvDoh79GFUKofe04cTqfoach5CZCP7gE
         eR/MvWM2Dy6JBjKcaVl3UTGv2aDjCZJdL21RB0587yP0prX9XHES0x7v4rQHTgXFcsrH
         jtcCH9rlRI8dD0Fgu6RvK0K5EUU/lhsEPaPgWoyqehl45+U9KvfUQvctKfxx3o4e7sq4
         xS0IOUwsd+tqh5twUZKqhQEfi4cuLi9M5DrjqzvXm47mXq09F62qfuB6gS3jcySv6LY9
         ygcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970833; x=1798575633;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tceDgsajgWYirHKaTcPuakxzwhx7P7MfrNzKCOqarUw=;
        b=V8I4pwyD8o6mJH34ytB2scR9moy7CdbCKHpkspWNBzaagnHaw0cRH1BoexbBjaBFvY
         7bqzJnmKDdV9SvIyKGRv5TzHeLOzLAze+s5872gYNndcfS4DSLkcqJbv7MWIPtdUv/+i
         6OvC+Xqy9+F2yLKfFLVp98/TxQvvpf7JXJILhdvHSeZLIeu0uewj02a3Hzp5cRWCAqnK
         MLkT7GXLYfaMS19xpqYdPX1GCs3i1vPPy0alvNIBvtZ8DHbW4QeBX7hqX/jE96nTMZlf
         WzvsFMWeQBCGVqcvrJmmifNkMdrma14TGCbZS+h6eVncsbd8/r9DlxA6xVTqFFvPVxKG
         5mtw==
X-Forwarded-Encrypted: i=1; AL+hErEr5pZIHtn5MTGtQvNVQj087rbGXPbgcQSw+M2TlvpAVWCUdDYoXbmen4yFe7cv81GQo0bPzl20AhsCA+c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQm9Cq3YE0vYMgywaxUJv1bRIy2PNiq3hLUCw7hAoAzHD25X7q
	TeatQsR8tjN8NpQLRgJYxs21elE7qJN6OWisJlrikJyJSwyU620zG3F4jLYC4d4i
X-Gm-Gg: AZFdTZfeTdEj/ohd6xw69S1YR8zba2w0/w1TOUDDFPCGpNcgR5PWFTSFlkCwE4lW4xZ
	Ou3RxXBW3sh3tsW/65bwdjqX7swo7MeQ1RgTuW5ksphq6EYvD86HMBfgXrBWNMSsvjnlFjEIwaw
	+/yMnna2Qx6zGoHC4SwFknwh/TIq4PMrTj7NYqAMRiXXMXZS0u1lCkzszdmEekL/j+9ea/HB4Os
	B+s6S9P8DrJNg/pX0ysKjbbHitvcve/LHVlXY08Efz8EzaZlDDOZa1nMhSoCgShYA71KSg4raXc
	5/3r8cXcqKdffor3/+xr7awXTB2Sy8qOn1/53cdrE9xnzwkrzZ8/Z375Fv7ng5+mbp7xPoi3tkj
	KHQfhhdhmtn8CxNldEELsI9QSn8tWYq9WiAS5IxP7POKpce8tMLtAMa+qZ/WLGUEJc4iBhu9VAA
	n3b0XeCgBD0R1vOKZXApcaMbXUwDECdnFThrOBJocVfbF6Y2dSfPOtEkre5/dhnqS5mRd/9lfFC
	xeiOpFaSj6siIhCExWAp24lf9GiyS4BhdTF6XNpLR9YVTAQTm7CrHkDqoBJzSskq9U48CYZBq7z
	azq1s18aguwnxbI4hieBe6kjmGWF9ArFbbGtzXBaLkYIok73bfLlq8nNxkNfrhSl/wTAd3rYlZh
	aWAn4qzkDkQvEh6BvDYpIMPNsNREpDQSXx02uGXM5wCySZEXdgZdgaZfyNWQm94A=
X-Received: by 2002:a05:690e:4889:10b0:681:eea6:4a7e with SMTP id 956f58d0204a3-6820e999b5bmr798636d50.22.1797970833233;
        Tue, 22 Dec 2026 12:20:33 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ed63b0sm52634147b3.31.2026.12.22.12.20.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:20:32 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Tue, 22 Dec 2026 15:20:31 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:20:28 -0500
Subject: [PATCH RFC 2/5] drm/radeon: make ring and IB writes visible to the
 GPU on parisc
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
Message-Id: <20261222-b4-parisc-radeon-coherency-v1-2-116577b78bd9@gmail.com>
References: <20261222-b4-parisc-radeon-coherency-v1-0-116577b78bd9@gmail.com>
In-Reply-To: <20261222-b4-parisc-radeon-coherency-v1-0-116577b78bd9@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3778; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=cY5i4Y+B4nxpMHnmzZiLpmvh8ZQ1crlvY9cmGXv83h0=;
 b=kA0DAAoWrOspdAyaTpcByyZiAGsq24uh3n0hscvdnrAzwf84t7nkcKN5heegmH3aTm9C8088j
 oiRBAAWCgA5FiEEXq8hBJqGuKVMyxv6rOspdAyaTpcFAmsq24sbFIAAAAAABAAObWFudTIsMi41
 KzEuMTIsMiwyAAoJEKzrKXQMmk6XpQIBAMWmWA9IK943JIKkw8WLm1l/ZE7Kerpc3GXFRiwd8c6
 mAP9KVPjRkwlTPLxJX7/sqZRe5aaOwqCyQtpGT73SbkAECg==
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

radeon writes the CP ring and indirect buffers through ttm_bo_kmap(),
which vmap()s the GTT pages of multi-page buffers. On CPUs with
virtually indexed data caches the vmap alias can sit in cache lines
that DMA does not snoop. On PA-RISC, the IOMMU programs each mapping's
coherence index from the linear-map address of the page, not the vmap
address the CPU wrote through. The GPU then fetches stale ring or IB
contents and the ring test or IB test times out. On an HP C8000
(PA8900, Pluto IOMMU), a Radeon 9100 (R200), a Radeon 7500 (R100) and
a Radeon HD 4650 (RV730) all fail the ring test.

Flushing the vmap alias with flush_kernel_vmap_range() fixes that, but
on PA8800/PA8900 it flushes the whole data cache on every CPU with an
IPI. Doing that for the ring and each IB made every DRM_RADEON_CS ioctl
take about 10 ms.

Instead, have radeon_bo_kmap() return the linear-map address of a cached
GTT BO on parisc when its pages are physically contiguous. The GPU's
snoop finds those lines, so no flush is needed. On the C8000 the rings,
the IB pool and the writeback page were all contiguous. If a BO's pages
are not, warn and vmap() them as before; the ring and IB tests then
catch a ring or an IB pool that the GPU cannot see.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/radeon/radeon_object.c | 44 ++++++++++++++++++++++++++++++----
 1 file changed, 40 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/radeon/radeon_object.c b/drivers/gpu/drm/radeon/radeon_object.c
index bf94fa86f29c..b8975895e6bd 100644
--- a/drivers/gpu/drm/radeon/radeon_object.c
+++ b/drivers/gpu/drm/radeon/radeon_object.c
@@ -36,6 +36,7 @@
 
 #include <drm/drm_cache.h>
 #include <drm/drm_prime.h>
+#include <drm/ttm/ttm_tt.h>
 #include <drm/radeon_drm.h>
 
 #include "radeon.h"
@@ -215,6 +216,38 @@ int radeon_bo_create(struct radeon_device *rdev,
 	return 0;
 }
 
+/*
+ * ttm_bo_kmap() vmap()s a buffer of more than one page. PA-RISC DMA snoops
+ * the cache at the kernel linear-map address, so writes through the vmap
+ * alias must be flushed, and flush_kernel_vmap_range() on PA8800/PA8900
+ * flushes the whole data cache on every CPU. If the pages of a cached GTT
+ * BO are physically contiguous, return their linear-map address instead,
+ * which needs no flush. TTM allocates the largest blocks it can, so only
+ * fragmented memory should break up a BO as small as the ring.
+ */
+static void *radeon_bo_kmap_linear(struct radeon_bo *bo)
+{
+	struct ttm_buffer_object *tbo = &bo->tbo;
+	struct ttm_tt *ttm = tbo->ttm;
+	unsigned long i, pfn;
+
+	if (!IS_ENABLED(CONFIG_PARISC) || !tbo->resource ||
+	    tbo->resource->mem_type != TTM_PL_TT || !ttm || !ttm->pages ||
+	    !ttm_tt_is_populated(ttm) || ttm->caching != ttm_cached)
+		return NULL;
+
+	pfn = page_to_pfn(ttm->pages[0]);
+	for (i = 1; i < ttm->num_pages; i++) {
+		if (page_to_pfn(ttm->pages[i]) != pfn + i) {
+			dev_warn_once(bo->rdev->dev,
+				      "GTT BO is not contiguous, its kernel mapping is not coherent\n");
+			return NULL;
+		}
+	}
+
+	return page_address(ttm->pages[0]);
+}
+
 int radeon_bo_kmap(struct radeon_bo *bo, void **ptr)
 {
 	bool is_iomem;
@@ -231,11 +264,14 @@ int radeon_bo_kmap(struct radeon_bo *bo, void **ptr)
 		}
 		return 0;
 	}
-	r = ttm_bo_kmap(&bo->tbo, 0, PFN_UP(bo->tbo.base.size), &bo->kmap);
-	if (r) {
-		return r;
+	bo->kptr = radeon_bo_kmap_linear(bo);
+	if (!bo->kptr) {
+		r = ttm_bo_kmap(&bo->tbo, 0, PFN_UP(bo->tbo.base.size),
+				&bo->kmap);
+		if (r)
+			return r;
+		bo->kptr = ttm_kmap_obj_virtual(&bo->kmap, &is_iomem);
 	}
-	bo->kptr = ttm_kmap_obj_virtual(&bo->kmap, &is_iomem);
 	if (ptr) {
 		*ptr = bo->kptr;
 	}

-- 
2.56.1

