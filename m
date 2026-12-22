Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970801;
	b=Oih0641J9f9BKPIWMw2RyE8fPT+whVC8QKi8i3MmeGsbcdBqDQg6nH+Sl4Qv3+bXrQkK
	 88iJfe6l+xdJpgCkU6+cfHcFZJCDpnGzkWuYNHNuTo6loQ4IPqBr+uDiOjCQem6weF4Ya
	 BAgnlh/o5pee49j5XPhnQtoqS3SICw0QTLB9vf58pXhfh3Ne6gWWxgLhnf6NnqGuxqfId
	 D8vVKf0n4kLMy0g+wdbKu+qSeREDiQJmZkAInz7joBCK60gJpYgiAK8UWr4TjF6bXdb+A
	 m/DjlqnDPz25dsulG+yzOdyV3Jf7rcoL/gOwqwGtbDg8rJPcLZsEBqC52Ar4zGUUg+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=vJvJ4OIFDDE3UKn2eCgCN5s30r2MPJCofHWwEiMPRMQ=;
	b=HNtEBjEWaYRsWWnt4Ao1RfU7yc0UdlBpf1BLiz6ogwLaC0LsLOYuS+E5Pb672senJ1tN
	 QM/aFeIHuFcnfJxULtggRR8fSscGkvRK8MT1S1kFZ+37sPgPwoMEQ/vtQ4inMf59cEf/4
	 1Gu3KbFfsZB9M3zYlWDTr5ou/PsKugYL/4yfxDYJmzcp9Jb9p5tSbzxsdVuZOtmwzfkHN
	 yBqWwYcOkvmGVlLnDCdqixbyjGaGKYO/1CZsFxZs0TFpSQf1kBmDwhLMsYuEcCYAn0UVM
	 HwpMDX1g4qAIP0P51YTjGh5IgtZzA4ReMwGbS9EvLjju10k/OpGfqkhtNej8DwZYkcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z2fLPKJR;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CE7D606A333
	for <linux-parisc@vger.kernel.org>; Tue, 22 Dec 2026 20:20:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CE7D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z2fLPKJR
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b8f6f6b224so11157037b3.1
        for <linux-parisc@vger.kernel.org>; Tue, 22 Dec 2026 12:20:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970799; x=1798575599; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vJvJ4OIFDDE3UKn2eCgCN5s30r2MPJCofHWwEiMPRMQ=;
        b=z2fLPKJRLFktBnNYS0kGxGCNWFm8sOUlz473qvKMlVRGmC56ENRb7iFlgW+2Gu6Gz2
         Rtz1q/Eo4bCWwxx3QqF47oroSZYWwLPwlLHCRcIV+gpVTUVjjrlK+pnyPImWJFJbf/Z+
         tEzSE69J1gcf3Zr5zN1PR7c9KzQsFdOy8FDaRrhgVNFHcK4W64Kf/GHnkglOMIL83vdf
         WlDQjN+iZIjQQm9P70CPrs7mP85tkNuektesblgnppXJr4dztcLNkxQwXtOGoNYCIv3a
         1zWQVnZFMRb0ZlUrDR9uYqjtGvfrjcHNC7x2A023jC8MjYdjygEPwJ+uLJXVsEJ2cx5h
         +9JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970799; x=1798575599;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vJvJ4OIFDDE3UKn2eCgCN5s30r2MPJCofHWwEiMPRMQ=;
        b=iKI5Q65YJL8KzzxAR0HRnlSD/p0P/jD1xkLfBpb9NgqZL4ZFxKZEewBEsWPnTbpeZ/
         bLXDAVeplEXKdHsZp2nZu7RIiYrmi6DkfBNa4MXgatL/d7UjEjqVNE7OuPiEhv3x8/8p
         Rkh6MHsPH6+zUIupQEW5mZh50D2SHEZdJ/cAdGg0Me/AzeiGNW7gzyKR/U2mKK0Eo/nb
         OJOmhXQn2YFak9ETH9oMtPcdYQCszjlWPTAJG/AFgenX9G/gXadk/JWjlaZN4N3kJ0Oj
         66kyLWRTsSZ42yErO1mBhRcQwWE/fmp2QDdAqNUY9B1InxDlYFa0Tp034k6zdlfkUe7Q
         d99w==
X-Gm-Message-State: AB4q+uE0mUC6U5iVO1AF9UsuCUtGmWQL8T2u6dZQMjOUsTSxqNnVPa+5
	HjVTRArDbG1FGYpe0Wxbth3kQuPx7FVDYD4b/nbn1OvJ39vaXZRcHbUzsKmX96cr
X-Gm-Gg: AZFdTZflaWhN6QIyIJOO9bpCH6ORRY4+SoUA6ApkGZNf2HZIrL2yCgL/mqo5QG5U8r/
	dy4R5fq+1AXYgqjpIqKBSGY1X/Hh5QcfkF8shG3PfBakHIrvyn7FM1n+1llMaD9zd0nk8wAIsRE
	ugYLj7Z1eWsVWkxH1/RitXs4qrRTYpXZM9gPD0pNx7rD8iW3Ev2MuVzIfRtEziTkRsJCQGfd4++
	152Q9AUKwFuRBFgRPxkFjnQLJjKC1QGRz+v3tO/kPbfHH/izImJBeYNlU94ANjagahN5FJf0o3Z
	qfEGS/AxHXli+kJb+BriXh6f2I48PHZxWqKrByPJbpIn2cOwhSzNE1tVfFMQ/blpRVmX65Y8jT6
	+MRmKY+H5VCjoDDy35lq3EaGxOGZiiZmNguRjd8vYOUJHcl3vBMtaOMUoTP23nXo+dR7lvR3Y/v
	cfK0a8752xmDEGC+retppuAzFDtvGXdKaEw/2umqwpd2RruBSHuNFyFRYTxV+oQIujuXhaXzA1Y
	LCExChqcPKW7h3Ak+GSfE30JyQ5o/pvwuJKhDM2qt32DyKADrlXTOxjl3Y0pTLpWnWbwhiRUgFt
	wRJoguNMDae8sMT42WGY02B9HbqHbBYIV1C8dUofudQlWY2nAm37bot1viBPepSG2IH6xJRFGoh
	JBbWRTy/fagTgkHTb0dIgIDNTOiD7zW1EUWsicsK3OsWW3isOYYEu/wALLFjmg1q6r57ImwERb/
	kOSv7appTM
X-Received: by 2002:a05:690c:785:b0:8b9:450:b621 with SMTP id 00721157ae682-8b9193ac757mr8912017b3.96.1797970799256;
        Tue, 22 Dec 2026 12:19:59 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d9418392sm4501956d50.3.2026.12.22.12.19.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:19:58 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Tue, 22 Dec 2026 15:19:57 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:19:52 -0500
Subject: [PATCH 2/7] parisc: sba_iommu: fix mappings of more than
 BITS_PER_LONG IOVA pages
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
Message-Id: <20261222-b4-parisc-sba-iommu-v1-2-a170480a6e26@gmail.com>
References: <20261222-b4-parisc-sba-iommu-v1-0-a170480a6e26@gmail.com>
In-Reply-To: <20261222-b4-parisc-sba-iommu-v1-0-a170480a6e26@gmail.com>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>
Cc: linux-parisc@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4963; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=BrWbaac+l3HYtibFxZ8tlipXEX3ZtCj2Vw2JmUbImQA=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bqd73Uvk/h25Ivjj7RsTuEoy7pXti6yv2aFoLie6w
 /PjtZfbOiayMIhxMViKKbLErVdkmdW2Y6nPaelfMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 IZChY8TAxSkAU/3Nm+F/0I4T0UzFduxNnUFzAsqZRU58OsG1c87cNwuDTp6K62f+x/Df54e3cu2
 SHaqrL7Z/esQSn3Cjc3Zk3lmTOTYmYomPt8TyAAA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

sba_search_bitmap() and sba_free_range() handle a request as a mask
within one word of the resource bitmap, so they only work for up to
BITS_PER_LONG IOVA pages (256 KB with 4 KB IOVA pages). A larger
request computes RESMAP_MASK() with a negative shift count and marks at
most one word busy, while sba_map_phys() and sba_alloc() go on to write
PDIR entries for the whole range. The next allocation then reuses the
unmarked tail of the range and overwrites the PDIR entries of a mapping
that is still live.

TTM maps (or, when it uses dma_alloc_attrs(), allocates) each
high-order page of its pool as a single mapping, and radeon allocates
its 512 KB PCI GART table with dma_alloc_coherent(). On a C8000
(Pluto) with a Radeon 9100 on a Mercury rope, every 1 MB GTT buffer
that radeon test=1 allocates got an IOVA only 256 KB above the
previous one:

  PCI GART of 512M enabled (table at 0x000000004B240000).
  bind off=0x0      pages=1   dma=0x4b280000-0x4b281000
  bind off=0x1000   pages=256 dma=0x4b2c0000-0x4b3c0000
  bind off=0x101000 pages=256 dma=0x4b300000-0x4b400000
  bind off=0x201000 pages=256 dma=0x4b340000-0x4b440000

so the GART table, the fence page, the ring and the test buffers all
aliased each other, and after a dozen buffers the GPU read through a
PDIR entry that a later unmap had invalidated. The IOC logs an error on
the rope and the machine takes an HPMC.

Allocate such requests as whole words and free them a word at a time.
Align them to their size in words rounded up to a power of two: the
single PCOM purge in sba_mark_invalid() rounds its range up the same
way, so it then starts at the mapping and covers all of it.

Cc: stable@vger.kernel.org
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/parisc/sba_iommu.c | 53 ++++++++++++++++++++++++++++++++++------------
 1 file changed, 40 insertions(+), 13 deletions(-)

diff --git a/drivers/parisc/sba_iommu.c b/drivers/parisc/sba_iommu.c
index cece5b4ecdef..b5c5394d7bed 100644
--- a/drivers/parisc/sba_iommu.c
+++ b/drivers/parisc/sba_iommu.c
@@ -28,6 +28,7 @@
 #include <linux/dma-map-ops.h>
 #include <linux/scatterlist.h>
 #include <linux/iommu-helper.h>
+#include <linux/log2.h>
 /*
  * The semantics of 64 register access on 32bit systems can't be guaranteed
  * by the C standard, we hope the _lo_hi() macros defining readq and writeq
@@ -357,20 +358,40 @@ sba_search_bitmap(struct ioc *ioc, struct device *dev,
 #endif
 
 	if (bits_wanted > (BITS_PER_LONG/2)) {
-		/* Search word at a time - no mask needed */
-		for(; res_ptr < res_end; ++res_ptr) {
+		/*
+		 * Search a word at a time - no mask needed.
+		 * A request for more than BITS_PER_LONG entries takes
+		 * several whole words, aligned to the next power of two
+		 * so that sba_mark_invalid() can purge it with one PCOM.
+		 */
+		unsigned long nwords = DIV_ROUND_UP(bits_wanted, BITS_PER_LONG);
+		unsigned long align = roundup_pow_of_two(nwords);
+		unsigned long idx, i;
+
+		idx = res_ptr - (unsigned long *)ioc->res_map;
+		res_ptr = (unsigned long *)ioc->res_map + ALIGN(idx, align);
+		for (; res_ptr + nwords <= res_end; res_ptr += align) {
 			tpide = ptr_to_pide(ioc, res_ptr, 0);
 			ret = iommu_is_span_boundary(tpide, bits_wanted,
 						     shift,
 						     boundary_size);
-			if ((*res_ptr == 0) && !ret) {
-				*res_ptr = RESMAP_MASK(bits_wanted);
-				pide = tpide;
-				break;
-			}
+			if (ret)
+				continue;
+			for (i = 0; i < nwords; i++)
+				if (res_ptr[i])
+					break;
+			if (i < nwords)
+				continue;
+
+			for (i = 0; i < nwords - 1; i++)
+				res_ptr[i] = ~0UL;
+			res_ptr[i] = RESMAP_MASK(bits_wanted -
+						 i * BITS_PER_LONG);
+			pide = tpide;
+			break;
 		}
 		/* point to the next word on next pass */
-		res_ptr++;
+		res_ptr += nwords;
 		ioc->res_bitshift = 0;
 	} else {
 		/*
@@ -498,18 +519,24 @@ sba_free_range(struct ioc *ioc, dma_addr_t iova, size_t size)
 	unsigned long *res_ptr = (unsigned long *) &((ioc)->res_map[ridx & ~RESMAP_IDX_MASK]);
 
 	int bits_not_wanted = size >> IOVP_SHIFT;
+	unsigned long m;
 
-	/* 3-bits "bit" address plus 2 (or 3) bits for "byte" == bit in word */
-	unsigned long m = RESMAP_MASK(bits_not_wanted) >> (pide & (BITS_PER_LONG - 1));
-
-	DBG_RES("%s( ,%x,%x) %x/%lx %x %p %lx\n",
+	DBG_RES("%s( ,%x,%x) %x %x %p %lx\n",
 		__func__, (uint) iova, size,
-		bits_not_wanted, m, pide, res_ptr, *res_ptr);
+		bits_not_wanted, pide, res_ptr, *res_ptr);
 
 #ifdef SBA_COLLECT_STATS
 	ioc->used_pages -= bits_not_wanted;
 #endif
 
+	/* ranges of more than BITS_PER_LONG entries start word-aligned */
+	while (bits_not_wanted > BITS_PER_LONG) {
+		*res_ptr++ = 0UL;
+		bits_not_wanted -= BITS_PER_LONG;
+	}
+
+	/* 3-bits "bit" address plus 2 (or 3) bits for "byte" == bit in word */
+	m = RESMAP_MASK(bits_not_wanted) >> (pide & (BITS_PER_LONG - 1));
 	*res_ptr &= ~m;
 }
 

-- 
2.56.1

