Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970798;
	b=sKeKBA2B6Hq2QaSyOjsg0lBoPdJHcQDXy0lDlD3Akm9eQsakUXhGuKL23DENqUev7sGF
	 plCMPvk1CDaoGWV4IuKIyeCcsJyFSG0N7AMaJlhr7NZiTo9XX18MUicxV6W4fnpMx7xHv
	 b5IAIVDiEtCckM22l+oAjgNu8ZTs0nOGcY2WEbUmb4kha3ZsB67pApayhcbXLID/vFWO5
	 sjLIRdgEacImKWnLMT2EarAZnTY80Tyqm49774UlHb9IbAk8TWkaRuqyIjLsTnot8trrO
	 etrm495+i6tHcbw+HLg+tkQcHKTkbEPzVzg1uOmstI5CWXIppAByxKuu7a+OHl71nzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=6s022OvGj4VdWD8nnUivN2/B7XVxRH5/x0saqpYnAFA=;
	b=UUWWJDGVIyefHYLkKaSjD21Qt11l0yybYuqbFUXr6qOLW7vp11SC143DjpKTZGTSCYkv
	 m9HEQ6qFizH5QlhCk+gyVKzPJJektPUOfFDS3li7AotX3oUPhuP13Qe2iqvanbOhFZlMv
	 PwmtqvSxC65Wk+MI+0giETJyCFfSxaJxJtDgtJvGNcuJRDMXQUFvN7lMtG3VEO6HmYuxE
	 drICAzdBvtVidV3tyJTHVJO+kH8o0JePZu8umr3yJuuzEJqRPXBTFQo/fSxxxIUW3SAwD
	 dj9VFkN1lhlKQSjN6xRcsypeTrtDPLrdQX7RZ1NJ39Aj+5+KpX3zo6ETT6U3/hZyTIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bisDkMpA;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E7D6606A31A
	for <linux-parisc@vger.kernel.org>; Tue, 22 Dec 2026 20:19:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E7D6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bisDkMpA
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b8fcc245baso11599407b3.0
        for <linux-parisc@vger.kernel.org>; Tue, 22 Dec 2026 12:19:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970797; x=1798575597; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6s022OvGj4VdWD8nnUivN2/B7XVxRH5/x0saqpYnAFA=;
        b=bisDkMpAQFEJSRpD1h15KNYLIDwcp6J2nVljeDIMcaa814NGxwSnA6JjHzS9TWkZbY
         JcAlkjElinE7S4Y3uzcQ19/T2LENjRDlNA15mMPIYSQIVfboRk5qDc0yPWpglOjBBCmH
         eUzBPXG0l1GrAZ/dLiBVdUoIMMiTFGchBB6BKRDoH7zNsxid17nTw9PnRQV1zQRyBKFr
         aabkTTGXaWj8ZpLDR8JDMVxUCD6rYYU8WqR+wjZnjSCKqc20c+nj21maP9LiALsodgEO
         j4XzYKPP14ACmWy5RkQhcLOQrLxhX1f+iUTYY57tKZq51qoAJnjBYrQanWc6JMUxvk7n
         OhkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970797; x=1798575597;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6s022OvGj4VdWD8nnUivN2/B7XVxRH5/x0saqpYnAFA=;
        b=RzK7BdBP3qSxdUEJVb39OHRR5g5qhevhiJxyOgbVbN8lXQMWRcSGnTQp2t5p4UAf4L
         fqa6WY2M8SsNUHoaEgyQmp5pTZyShItXeTuV3TXL2ez6Mwk64mAsF6TaH/zRRs6ospVK
         wMoxpfbcacbYSNDdFf+R+7KHkLc5E9JHKsYu0kdTNCgSbUJFk8KiFtwn8/oJBWqdu8GH
         hJmS+1EdamUXFJpZU1Nm05TjDgPGG3Pm/zOoj/37MzlFhDTcjxUib3PuYzc8FdtggmQi
         iU16iUcjM/NXFERR3N8WpkPtAvyx4f7xgsrGZ3Wnms95CtUfuWeQycM3Nr0U3bIajyf4
         M05A==
X-Gm-Message-State: AB4q+uFYcyNsKbh/imkAGvB2Opxdr0W0/hHC1jSxCqwlObTIGpqD2eim
	ztS/z5RRq4i5txLKUk2UUHLqBPoNR6jn/+tn2PBUmXylX3ibdGesZm1b+R14++9K
X-Gm-Gg: AZFdTZckBAPqd+Ir2mup30EUXss30QSuj0giJNJoBfTvv8reNlE67GLQ8ur8SK9n6L0
	H6NibXK7AQteXiidYUfrlMvHzHEJ8cCsKfIFWaG5CRf0jNlclDSKhUMRU3zjNFmVisoIQfsxaMc
	LCi/bWpzuX0/KTf4JuEOWqRin120NryD9YsMvd6+gE8npytpf5TjIJpJG9Wrok5h1dwtcIoHkLc
	FOtlIFqga7x3kOF6N0qm1yVbuwfPl5XqcHj/bMrD0J3J85ZxaS8w+aTYf29WZksgw096BC1fug7
	lOGlDX/0je6aXrE2kR5JL6o2X4Otf4+3SBmuDU9029YYYBHd3HxEtsLny5fLopN/5Urn1sxL4jM
	d3mROLzeb61z+m0iOnPAvOxk0EFl3E4azg6rrSoEzqfYyhvHQLgck5MnssZCzFrY6SFVvR8qzh7
	G8v+FFqKy7CyCMKTRKTTAmzEMDiX9uA8lW2HRtBnfD8Y2hRgOqBsJJ2uhaJOghb/vF/3oTZchAU
	KVBhLqjMEnY6WAmyiebHMMnBofviF7WnxfuS8HxS0hAC3X7l3eRXTZrHQoZiN0j+n+xLPvV8B1O
	mXn2m0Rq7W4RMajHKT83RtuXk6FZBnS45ege36OAxoROKtN3LjJQyPRvLTk0jKJmE41h1yldJ7a
	rFUMLQxCU2QWzRI1ArPTmxM5j2nqn61OBEiqsty3TqlCAF2Vnx7kHI6XKppw7BrM=
X-Received: by 2002:a05:690c:e189:10b0:8b9:2744:3cd8 with SMTP id 00721157ae682-8b927444252mr531707b3.24.1797970797018;
        Tue, 22 Dec 2026 12:19:57 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b9226bd983sm6519347b3.40.2026.12.22.12.19.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:19:55 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Tue, 22 Dec 2026 15:19:55 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:19:51 -0500
Subject: [PATCH 1/7] parisc: sba_iommu: clear undocumented ROPE_CFG bit 2
 on Pluto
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
Message-Id: <20261222-b4-parisc-sba-iommu-v1-1-a170480a6e26@gmail.com>
References: <20261222-b4-parisc-sba-iommu-v1-0-a170480a6e26@gmail.com>
In-Reply-To: <20261222-b4-parisc-sba-iommu-v1-0-a170480a6e26@gmail.com>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>
Cc: linux-parisc@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2055; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=XIOSfmdlHneiqgVANdgtq2HdEDt8ooYVTlvu6nkJ4vI=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bqff5Yj8dS+Vv7223XXN0aUbD4i72O8+72BkbHnt6
 Y+zn66FdkxkYRDjYrAUU2SJW6/IMqttx1Kf09K/YOawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyBDx4iBi1MApnpnAMN/h32Gix6zZXXvXcd3hFF69/N3E6/GH/gl7+8x09NYoG3BDEaGLZm/+VS
 2tJz1eDPJNKHHfNaXqQIFm75veGuukh7yeJkXAwA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

On a C8000, a Radeon in the AGP slot (behind the Quicksilver bridge on
rope 4) cannot bus-master: the CP never fetches its ring and the ring
test fails. Firmware leaves bit 2 of ROPE4_CFG set (it is set on every
rope but rope 0). Clearing it at runtime makes the ring and IB tests
pass. Mercury ropes DMA fine with the bit set.

The bit is not documented. HP-UX 11.11's gvid driver clears it, with no
rope reset, on the rope of every graphics device it attaches. Clear it
on all ropes, next to the AO bit.

Cc: stable@vger.kernel.org
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 arch/parisc/include/asm/ropes.h |  1 +
 drivers/parisc/sba_iommu.c      | 10 ++++++++++
 2 files changed, 11 insertions(+)

diff --git a/arch/parisc/include/asm/ropes.h b/arch/parisc/include/asm/ropes.h
index e2d2d7e9bfde..5fe6d7a489c9 100644
--- a/arch/parisc/include/asm/ropes.h
+++ b/arch/parisc/include/asm/ropes.h
@@ -167,6 +167,7 @@ static inline int IS_PLUTO(struct parisc_device *d) {
 #define ROPE7_CTL	0x238
 
 #define IOC_ROPE0_CFG	0x500	/* pluto only */
+#define   IOC_ROPE_BIT2	  0x04	/* undocumented, see sba_hw_init() */
 #define   IOC_ROPE_AO	  0x10	/* Allow "Relaxed Ordering" */
 
 #define HF_ENABLE	0x40
diff --git a/drivers/parisc/sba_iommu.c b/drivers/parisc/sba_iommu.c
index ecc7bb7a8468..cece5b4ecdef 100644
--- a/drivers/parisc/sba_iommu.c
+++ b/drivers/parisc/sba_iommu.c
@@ -1651,6 +1651,16 @@ printk("sba_hw_init(): mem_boot 0x%x 0x%x 0x%x 0x%x\n", PAGE0->mem_boot.hpa,
 				rope_cfg = ioc_hpa + IOC_ROPE0_CFG + j;
 				cfg_val = READ_REG(rope_cfg);
 				cfg_val &= ~IOC_ROPE_AO;
+
+				/*
+				 * Clear undocumented bit 2. Firmware sets it
+				 * on every rope but rope 0. With it set, a
+				 * card behind the Quicksilver (AGP) bridge
+				 * cannot DMA: a Radeon's CP never fetches its
+				 * ring. Mercury ropes work either way. HP-UX
+				 * 11.11 clears it for every graphics rope.
+				 */
+				cfg_val &= ~IOC_ROPE_BIT2;
 				WRITE_REG(cfg_val, rope_cfg);
 			}
 

-- 
2.56.1

