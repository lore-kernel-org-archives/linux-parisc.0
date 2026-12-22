Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970839;
	b=JzoqjOYwM9kVRKVwCruNgLZ34GjcmpQhA+NWUZBBUrWfwgRsyvX7rD98SgeiDjJ+7OdJ
	 rRl8adSTST7zaXX5zmpVvUfEmxAD3k2kL+INqCfceYiYh02KhwYWbE+2fo//3ClsSO6f0
	 MynORPKBQej5zMmaZOL9IyBnvCJ3jLUSXKEtZfdcGwFo7SHna0L5iCvXkkRDletscHEi3
	 l2suX6S7rPNDRss213r7kqv4oZfYIoDxwziaUunFg+gAbhxDzoqs1fH6NQDrVag4tv0m7
	 RUdxHiBv3pFYdoVIz4VJn+4s6d2oHt5QwbCo7iKe74uvXsKC/cTyB29OmZHw0dtYVWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=5xkYu6MIIKYvzxv5nA2hyKWeElt99I1U+wK2I/I6DRE=;
	b=k7fLOIrC/PCoWo0fWhiyA511f9Ej8DvnCUWa5UfMB4euym793gcD7L6GmbGKWCEpdXZH
	 NGir8pryWlP8JkqLuRxiz28LRyFmWdOc8hfNELEg+dbs0K7Ol9qcoqAYn2GUgzBWA5GYF
	 +QLajX7mycymDGpChx4/ToM4FPP6OMDVzt9vaEmsFIcqjnCsTC+J1nU8VHdWSBvIr24Cg
	 F28nM0GtBVQM6rg6xAUX4qWQ7cGaG6DJJgGJ5r2KYhMApGkf1il0aKw1uaL76V7aqn1Yo
	 bW0eMQRPqw9zxBjz12rSe6bYt7FiWDEiZsy1hZjWuONijRWc722hm4nF4l9DMdZ7m/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dMOXKSg/";
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 362F9606A33C
	for <linux-parisc@vger.kernel.org>; Tue, 22 Dec 2026 20:20:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 362F9606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dMOXKSg/
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b8f6f6b224so11162747b3.1
        for <linux-parisc@vger.kernel.org>; Tue, 22 Dec 2026 12:20:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970838; x=1798575638; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5xkYu6MIIKYvzxv5nA2hyKWeElt99I1U+wK2I/I6DRE=;
        b=dMOXKSg/jq4xDDiyqhE64f1jcc0sUC6BhQdpeKrjdwyufC4tHlwq0XrK27oby4A/A5
         BDVqubKNKOxZGfzIGk5D4RfsofWqpJGKsnNM98zr+U27Qezi3BChyfi0xGZyudp+Zibh
         nsC6ZdoOavZU5l7kAfSqP5wrwaQkmxM9cxGIwCtQ95UgwUJEAG0AHfndGHHt3zF3hGoa
         USClqh0UhirJ+JjyO4474yg6JUtxcqhCmROX73F5pyNQpf8JtCEQAdAO/TSJqqVOBe9p
         ssSWnW7N6cqzkCdhJ/06iRptjDZZlIEni5DFRosl1cPb2yqyGJN3kNahZhs6XzBoZnAS
         yySA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970838; x=1798575638;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5xkYu6MIIKYvzxv5nA2hyKWeElt99I1U+wK2I/I6DRE=;
        b=VguB7PyEeaFBkAONJ8Lx8sAUpBu8nyFaUQOB6lvwL81xQtZ7wZsC+bTeT3eP34FWj5
         ufANKPD6mATANkfug6HXuwF9L5KgZZIL0i+uN6w6o9SYpWWPKYAjiq5k+W7RYaN5uslK
         qhnxfVkwKWJSS2FY7s5j9iQLNDf11xru1ZOQZgYKU0dIqk8HG5XZrosUYWWOhkmt0tq6
         jzcppzyT2SGc6fPrQgw/inAthbgNmWjjNQLHuKpMnL+rnuGz/naLjU8onLrl7wIPivLD
         W0ijpIPWPZrG6Md30zFkd52+VHaeK3vtL7WEQeALUQ23benZmgeZ3KkVx48gthFvjJvV
         bKnA==
X-Forwarded-Encrypted: i=1; AL+hErHSOEO7mbYkwaGwCMN6g55MX6/Yo91p9meWwcxvfnoNexFtVpZpsZVLpHNmerSozlhTpggJ851PupljXXY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFW+DCNrC4ioPowP/V5SBJmRx1fCorNEpTdzpJnbglLh4FRwpAW
	zd0vAzuxjxDeXr3TfCxDmTu5BLtbF9pwB4fBN1g4wgjaeI2hrGiJFsjP
X-Gm-Gg: AZFdTZfDflUUWBv/llvxYDo4zO7y+YwNnsHusoH9lUfbwmeMj6EoEWRDPmd+YYWLyb+
	zTK6ZiluUl9M7zacaNdq0CWdM7Oh/VjV+BzypxT2vPUd2khTXm5o0m+K2P68ny/iapcypPUhIdZ
	2PzqPnbtkeINnu7xIkGjcTTWvGN6RAo+IoIZcqqHYQAeDaavyPEbrpqhgnSg5P3O/GuzH1pQ8EB
	T5TSYvxlvjQVwrFJlIrgSlYI7RDi2jJLkkEqGN0uikA+R8FUL532p+37oYCnTwHRs0cnRoDDLrX
	cgIhjp7K/lrnoQcIprQyAH2/Byd6mULsMnvX9NPU7znB0+EAPEaNy8G9q9148mUZDOrHhsZNQTc
	UONxN2ZDTe7OT8aHtvynzaLpp8OzDn4oi1cpQsBP7juNSuFR3rydUQUQypskdzSI5pmnLWDbWeF
	JT5tm0QNQhC+Zjs+LdoVUte+6Hj2YtDAr1btjW2o6LG80Mxj2WZrwxLY+GEPkmj2fVbuo4LdKaI
	P7GK/IjmBE7nwCFAjYmWMeSIVi3ACnFzui6oUdwSQGkHJ/Ees7Apr+zypRX7FCfn4DN6GP+1NTf
	ZjqXMQmjA7hPrxGaqRpn/Eh2BuPb1bD5AhNZyF+MM9n9RTJZEic0tQ5P1iQHho6osmgjGNm18Cg
	1D8vUquay7Wi04m3Zm1j39RhapobMXmJlCBXcvWWlEJXhblhOST8WwzAZMCfyk0E=
X-Received: by 2002:a05:690c:388:b0:8b4:fc2d:2fbc with SMTP id 00721157ae682-8b9193229a4mr8417627b3.17.1797970838130;
        Tue, 22 Dec 2026 12:20:38 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b9236de8cfsm5105897b3.20.2026.12.22.12.20.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:20:36 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Tue, 22 Dec 2026 15:20:35 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:20:30 -0500
Subject: [PATCH RFC 4/5] drm/radeon: flush userspace aliases of GTT BOs in
 each command stream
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
Message-Id: <20261222-b4-parisc-radeon-coherency-v1-4-116577b78bd9@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3834; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=0+lmigsU+40zzWixB7DsMbHPY111qaf0GQBchcNjj9M=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bnfnPFPljWN++iFR/RRHwSfhiMthly/naCx+ddb5Q
 WxjmPDpjoksDGJcDJZiiixx6xVZZrXtWOpzWvoXzBxWJpAh0iINDEDAwsCXm5hXaqRjpGeqbahn
 CGToGDFwcQrAVGsdYPjv8WSJs4CSiMTuJ6GV1RV/XKSt54SdLig7czTx04l1G67JMvyPr5HJKc2
 8rqrF937L8bvtKwyrK6dOWVl/0iilTVnp9SMmAA==
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

Userspace maps GTT BOs cached at arbitrary cache colors. On PA-RISC
the GART snoops the cache at the kernel linear-map address, so lines at
the userspace color are not coherent with the GPU in either direction:
Mesa's query buffers read back the values the CPU wrote into them, not
the GPU's results (piglit occlusion-query-discard,
ext_timer_query-time-elapsed). A whole-cache flush on every submission
hides this.

Flush the userspace aliases of every GTT BO in a command stream once it
is validated, with flush_mapping_user_aliases().

This finds only mappings made through the DRM device. It misses a BO
that is mmap()ed through its dma-buf, and userptr BOs, whose pages
userspace mapped before radeon saw them. Mesa's r600 driver does not
expose userptr on big-endian.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/radeon/radeon_cs.c     |  3 +++
 drivers/gpu/drm/radeon/radeon_object.c | 29 +++++++++++++++++++++++++++++
 drivers/gpu/drm/radeon/radeon_object.h |  5 +++++
 3 files changed, 37 insertions(+)

diff --git a/drivers/gpu/drm/radeon/radeon_cs.c b/drivers/gpu/drm/radeon/radeon_cs.c
index 2b3a2e3377ff..1bbd7db63e19 100644
--- a/drivers/gpu/drm/radeon/radeon_cs.c
+++ b/drivers/gpu/drm/radeon/radeon_cs.c
@@ -203,6 +203,9 @@ static int radeon_cs_parser_relocs(struct radeon_cs_parser *p)
 	if (need_mmap_lock)
 		mmap_read_unlock(current->mm);
 
+	for (i = 0; !r && i < p->nrelocs; i++)
+		radeon_bo_flush_user_aliases(p->relocs[i].robj);
+
 	return r;
 }
 
diff --git a/drivers/gpu/drm/radeon/radeon_object.c b/drivers/gpu/drm/radeon/radeon_object.c
index b8975895e6bd..ef7ed80d5cf4 100644
--- a/drivers/gpu/drm/radeon/radeon_object.c
+++ b/drivers/gpu/drm/radeon/radeon_object.c
@@ -30,6 +30,7 @@
  *    Dave Airlie
  */
 
+#include <linux/cacheflush.h>
 #include <linux/io.h>
 #include <linux/list.h>
 #include <linux/slab.h>
@@ -288,6 +289,34 @@ void radeon_bo_kunmap(struct radeon_bo *bo)
 	ttm_bo_kunmap(&bo->kmap);
 }
 
+#ifdef CONFIG_PARISC
+/**
+ * radeon_bo_flush_user_aliases - write back and invalidate userspace's
+ * cached mappings of a GTT buffer object
+ * @bo: buffer object, reserved
+ *
+ * Call this before the GPU uses @bo; see flush_mapping_user_aliases().
+ */
+void radeon_bo_flush_user_aliases(struct radeon_bo *bo)
+{
+	struct ttm_buffer_object *tbo = &bo->tbo;
+	struct address_space *mapping = tbo->bdev->dev_mapping;
+	struct ttm_tt *ttm = tbo->ttm;
+	pgoff_t first;
+
+	if (!mapping || !ttm || !ttm_tt_is_populated(ttm) ||
+	    ttm->caching != ttm_cached || !tbo->resource ||
+	    tbo->resource->mem_type != TTM_PL_TT)
+		return;
+
+	/* 0 if the BO has no mmap offset, so userspace cannot map it */
+	first = drm_vma_node_start(&tbo->base.vma_node);
+	if (!first)
+		return;
+	flush_mapping_user_aliases(mapping, first, ttm->num_pages, false);
+}
+#endif
+
 struct radeon_bo *radeon_bo_ref(struct radeon_bo *bo)
 {
 	if (bo == NULL)
diff --git a/drivers/gpu/drm/radeon/radeon_object.h b/drivers/gpu/drm/radeon/radeon_object.h
index d7bbb52db546..ac4eac949a2f 100644
--- a/drivers/gpu/drm/radeon/radeon_object.h
+++ b/drivers/gpu/drm/radeon/radeon_object.h
@@ -141,6 +141,11 @@ extern int radeon_bo_create(struct radeon_device *rdev,
 			    struct radeon_bo **bo_ptr);
 extern int radeon_bo_kmap(struct radeon_bo *bo, void **ptr);
 extern void radeon_bo_kunmap(struct radeon_bo *bo);
+#ifdef CONFIG_PARISC
+void radeon_bo_flush_user_aliases(struct radeon_bo *bo);
+#else
+static inline void radeon_bo_flush_user_aliases(struct radeon_bo *bo) { }
+#endif
 extern struct radeon_bo *radeon_bo_ref(struct radeon_bo *bo);
 extern void radeon_bo_unref(struct radeon_bo **bo);
 extern int radeon_bo_pin(struct radeon_bo *bo, u32 domain, u64 *gpu_addr);

-- 
2.56.1

