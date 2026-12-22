Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970841;
	b=UO9qgGhVJxq/H/CKSWooomyF0FdFC3+vgi03GMgJgY2n4HZeQ7N6WNhcBrNs/3pNa9a4
	 DoV4qVnQnHan44n3s/Ja8wuqdzXqCWo+cBZjJyKBCPCcyET1eOkLj0V4GfzSqNWRRMnpM
	 yBRIo5AKbx7z9zGFlWod+YPKmExTgiX7Zhrsk2nvq+SeDX/tLZMri0UGn00AVhH7DVFod
	 9qh8Zs0edEJW0RLYdrJHC+x5zQkPoKgZ2igyJgpLeeP/P5f96ZzKUMgncXUbA8oqrh7ds
	 Om3XD+kI6k4wtjDRYb/RR/tUwz8Cddt8tp9iJCZw1TfVjvgxC+6oQ08wlL94g81cUGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=0Skwo1ujVR5K8y7zhLGoO3vhWzkip/mmStfrBYlBUbU=;
	b=PA6h7tcTr7vaJ8fL+0v6sp+e7OULQNvL1Swoq28jI9KkLqohINMMd9eRBq4aSpEdYMPD
	 yg9P+LSfOlFsUtpBApWEN+2BgNWKtmrw71uda39L6seHSqCiXe5/UzlmTnAnW+5NtZSf2
	 S1A0KQu6yXneK5t2DyNcT/kVejKLNz+YwxsBp7np7+bOmgecDkjSoUfZk8lgNnAv5JR/T
	 F586/P+Q+XjWUtIXVaPDvj+A7OOM60MZGLTzq994NDe1OY/U4mdzMfiGpQn4H0Lr3z2Hr
	 iUsybkhNvhjT1ye+5VZA1OO2+yDwRlx+YfRkCzT/0VZwAtO5NpvV3goFi5CflPA53BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="NoR/HfQR";
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FF8F606A333
	for <linux-parisc@vger.kernel.org>; Tue, 22 Dec 2026 20:20:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FF8F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NoR/HfQR
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b8dd58ed59so11440977b3.2
        for <linux-parisc@vger.kernel.org>; Tue, 22 Dec 2026 12:20:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970840; x=1798575640; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Skwo1ujVR5K8y7zhLGoO3vhWzkip/mmStfrBYlBUbU=;
        b=NoR/HfQRr0UmJJb8iLj5JPyw3njjYDqV1MWiJxF3MgU5rOG7b4x3cOmQdQ+u2zOrKS
         hmmeE1ZSM65XJ4eKaP8Eb+BzAJkbhpQSxPkVxHsjyYXIFFBquL1Kp9cnaT/BPWUPH6iu
         5+sZexRjA2pOgYdtzpvwZb4GoptlkrUVrmVRRpZbreFK/b4ZPDvLsJ556VnuVX+t5umu
         U72IDKn2lwm4iImx2p6D2orejXqaPnlgOtEa3ybXjim6dWGGxLuE5Po7peA0IPtvV0be
         aZ+qKLjRucCZ0Fs6YT3op8bGQLhhThrh1/dktg8vmzM4MNTeMEtdQgZ4Xq45UfN5qpjL
         Khgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970840; x=1798575640;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0Skwo1ujVR5K8y7zhLGoO3vhWzkip/mmStfrBYlBUbU=;
        b=0xcfTuL3hb5T1E/+o3J8a5L5XzNoxa3q4oeyjmSRMXCMqZs9TkWSGpbGYxAJ3ith9G
         VLWieTB3i/+niseg60fctCsQeGiLc3UDEup+kZWCfwgSaQq5ZvkUcEL3s9uUJDSBhE1v
         FdDrzfDJlmNroOPGEEG7l5yaXU4I2XY9jTXI3eJDQIFWQLdRifEcJbagPiABmE6TAy6I
         WHLUqAJfLZt8cJPvA0XCd0E/6ehelRGEXlhXSzXKA4Nu7otWB9OlADw+dacr4lUD5+6I
         ZxE2mwdkew1Sar4SMKciMJhv3GY7ElUC+29sVYSi83cHOoFNVMa4H9b3NZZL18Fmu3y0
         AjqA==
X-Forwarded-Encrypted: i=1; AL+hErFOHzsZM7Qr/Hv7gP6p/rzpGgBKipfkjxYUfw9iOd5jN5ryT/z8nyrxwtQpmU3gmvK83SaInKOwsPk3rFc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyrbofG6n0KfJjR5I+UMEUPBuOzzKvec0lGH/mybVTvqTlSwrJ
	5ZMzzdlkMiryyi11qSrofarSzFMOxUilx1HzKma1Q7cWfNxQEtmT+4oy
X-Gm-Gg: AZFdTZfgNnES4n3ZqKG6IsrVmGuB8S0lMGWi4sBgcy3n+IXRuWycQnLUYpnZEMyaitm
	3ZgaAAZEoKFnWKmaxlZoQiIz3KS8tGKDJM1TBOm2Y/4PmQvKfAK2KbaheoN9eNtB07kOHIsqdXI
	QAUzQ0l7ARkp0FqFhGORSZl5/kN5uPR2JD8AXrYVk6xc6dKG7vP2UaO+l4Qm2NAvvgBUdD32tpV
	nN2yE3kG9knRhRSPZEYayg0MesaF/O7jjlKp/UBUU0kOcYzeaj2DtYUGs7fssXnfSZDQzJdoFJF
	CuOHlkubsW7c4g7mOlguvT1M+mK6L4M9vxqhoxXKvTtnz9qd94prQIaaq838jGJZbNJOCGOuhXG
	fgdlNyHo/FvI5f+RyrWvJNJiqP/MTdQc4qebr1xJj9L6csVRk7PqaHnPzJzEnxlypbQu4tCCLgL
	3NfC5jjjVo1M3mkR1MsjwnEHOpAuHYN99wKa7W2G9k5OVZIqM32Um8j7U3VdiECS0d3DIuKoGGf
	pgBlefpYpZ48y2PGbHiRebhdIsE1oCXoj9iweRqVTpE8oxM5ZiQ/M4E5zJT3kuF0974IrkClYbS
	UIj/bEEjXA3n+jR7I2THEg9sdsbNHXqEUmtiqYfO9GyAzqJVNHTjhlydZf/ZOHvwUyQYrG1beH6
	+6o8dVh/PhUSBvVq7W18v81wspFJZ31nr56bWevqFj5rNYFU2vsmMk4lJ3ytXTh8hPf3YoLJADs
	vRTaUkhUWU
X-Received: by 2002:a05:690c:1a:b0:8b9:221c:1b2b with SMTP id 00721157ae682-8b9221c1b7dmr5143157b3.67.1797970839587;
        Tue, 22 Dec 2026 12:20:39 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b9226bd983sm6527577b3.40.2026.12.22.12.20.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:20:38 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Tue, 22 Dec 2026 15:20:38 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:20:31 -0500
Subject: [PATCH RFC 5/5] drm/radeon: flush only written pages of GPU-read
 GTT BOs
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
Message-Id: <20261222-b4-parisc-radeon-coherency-v1-5-116577b78bd9@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3603; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=teGDGBiIkXnC0c2bhvn8J8QqaOKh4XxvVeY2GwYA8tQ=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bneXTXC/MkX37KrNxqvSTeZULLV+eaPh5E8GyRq9m
 gDTv6wPOiayMIhxMViKKbLErVdkmdW2Y6nPaelfMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 IZChY8TAxSkAU625g5Hh+4UA6d5TF81XBbdtZWluZj2+4HWFEVezkn3ooc9zNJgWMvxPOxN8w/C
 L+9Iq0daq20VW0t0N+oyaH9eZPv8iVerjZ8MHAA==
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

radeon_cs_parser_relocs() flushes every mapped page of every GTT BO in
a command stream. Mesa maps its 1 MiB upload buffer into userspace, and
on an HP C8000 flushing the aliases took about 160 us of each
DRM_RADEON_CS ioctl. piglit's arb_sync-flush-readback, which submits
300000 small command streams, took 163 s alone.

For BOs that the GPU only reads, flush only the pages that userspace
wrote since the last flush. BOs that the command stream may write still
get every mapped page flushed, because userspace's clean lines would go
stale.

On the C8000 with an RV730, this cut the alias flush in each command
stream of arb_sync-flush-readback from 161 us to 28 us, the CS ioctl
from 234 us to 96 us, and the test from 163 s to 121 s.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/radeon/radeon_cs.c     | 3 ++-
 drivers/gpu/drm/radeon/radeon_object.c | 6 ++++--
 drivers/gpu/drm/radeon/radeon_object.h | 5 +++--
 3 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/radeon/radeon_cs.c b/drivers/gpu/drm/radeon/radeon_cs.c
index 1bbd7db63e19..543b1ffb737d 100644
--- a/drivers/gpu/drm/radeon/radeon_cs.c
+++ b/drivers/gpu/drm/radeon/radeon_cs.c
@@ -204,7 +204,8 @@ static int radeon_cs_parser_relocs(struct radeon_cs_parser *p)
 		mmap_read_unlock(current->mm);
 
 	for (i = 0; !r && i < p->nrelocs; i++)
-		radeon_bo_flush_user_aliases(p->relocs[i].robj);
+		radeon_bo_flush_user_aliases(p->relocs[i].robj,
+					     p->relocs[i].shared);
 
 	return r;
 }
diff --git a/drivers/gpu/drm/radeon/radeon_object.c b/drivers/gpu/drm/radeon/radeon_object.c
index ef7ed80d5cf4..3eee9bef371a 100644
--- a/drivers/gpu/drm/radeon/radeon_object.c
+++ b/drivers/gpu/drm/radeon/radeon_object.c
@@ -294,10 +294,11 @@ void radeon_bo_kunmap(struct radeon_bo *bo)
  * radeon_bo_flush_user_aliases - write back and invalidate userspace's
  * cached mappings of a GTT buffer object
  * @bo: buffer object, reserved
+ * @written_only: the GPU only reads @bo
  *
  * Call this before the GPU uses @bo; see flush_mapping_user_aliases().
  */
-void radeon_bo_flush_user_aliases(struct radeon_bo *bo)
+void radeon_bo_flush_user_aliases(struct radeon_bo *bo, bool written_only)
 {
 	struct ttm_buffer_object *tbo = &bo->tbo;
 	struct address_space *mapping = tbo->bdev->dev_mapping;
@@ -313,7 +314,8 @@ void radeon_bo_flush_user_aliases(struct radeon_bo *bo)
 	first = drm_vma_node_start(&tbo->base.vma_node);
 	if (!first)
 		return;
-	flush_mapping_user_aliases(mapping, first, ttm->num_pages, false);
+	flush_mapping_user_aliases(mapping, first, ttm->num_pages,
+				   written_only);
 }
 #endif
 
diff --git a/drivers/gpu/drm/radeon/radeon_object.h b/drivers/gpu/drm/radeon/radeon_object.h
index ac4eac949a2f..6877359ee690 100644
--- a/drivers/gpu/drm/radeon/radeon_object.h
+++ b/drivers/gpu/drm/radeon/radeon_object.h
@@ -142,9 +142,10 @@ extern int radeon_bo_create(struct radeon_device *rdev,
 extern int radeon_bo_kmap(struct radeon_bo *bo, void **ptr);
 extern void radeon_bo_kunmap(struct radeon_bo *bo);
 #ifdef CONFIG_PARISC
-void radeon_bo_flush_user_aliases(struct radeon_bo *bo);
+void radeon_bo_flush_user_aliases(struct radeon_bo *bo, bool written_only);
 #else
-static inline void radeon_bo_flush_user_aliases(struct radeon_bo *bo) { }
+static inline void radeon_bo_flush_user_aliases(struct radeon_bo *bo,
+						bool written_only) { }
 #endif
 extern struct radeon_bo *radeon_bo_ref(struct radeon_bo *bo);
 extern void radeon_bo_unref(struct radeon_bo **bo);

-- 
2.56.1

