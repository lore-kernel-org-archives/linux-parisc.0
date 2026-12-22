Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970803;
	b=RcTpJrqMXpMDqNzTG7/kurVmYiSCFJ1raoRGLGfm6e/xKXcS8fbF/VCAK1DUQEHe+y63
	 5xBeWLhLHR1Qf17pVUOLQIXFgGOafVDKWWVwz7mHK/q2CyZjkwhEmpyvPsKK6hSJarYGV
	 pejMh6YptUgbBEop0DuhwKAZptWfYZsbT12jRchikoBb75n8ML1vv7Oq3ggPOqUbVF6ds
	 2iocPePzDVGExDnbcI54HgmakqBQ8rjbz1GLCWK6wNEzIFS6YTvwByvipNnMXYP+qsZPE
	 XvQZaXDHnpynlKrJhaAIoIMiaee6u2U7rc5zCtXBwWUoyvE6luFC/v4WXWNT1MIz39w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=MwbwZ2BKbSQ/kzAbMrb5O44lpm/MmdmiMjC+Hvopors=;
	b=Vl7TU1OSzZzceSQf6e6TXrBXnjL7UwxA/8qWUOpIm5YyLoNnyYP4czcH9ZMw+XZwnW4h
	 I52w9NSqmCnzD9a4rLcLzLAoW6JdIHExRMc7lBIQ7olVT8fGHnTPOZ++7DP5w1zmmwzpd
	 DywowVo8kYJL0QPgn0XWNgx/cfMLEvOlVjaByQUz3LowRHkgk1jePOwxGavSZVsiCa5vq
	 MwKBBo+lZbvseAiY13g4ZpNAvcwyWKHxbMO4gVjdQSLwm3/lhpKrwaPOteRLjWiiHD708
	 NYOVofX9zq1fEGwByZb4Qc83vacx8UibwGzQyoDtCMeVZeIyGw4n1lMUCYFLhmyJ9lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JBns+2Pi;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 075CC606A334
	for <linux-parisc@vger.kernel.org>; Tue, 22 Dec 2026 20:20:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 075CC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JBns+2Pi
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b8dd58ed59so11434907b3.2
        for <linux-parisc@vger.kernel.org>; Tue, 22 Dec 2026 12:20:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970802; x=1798575602; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MwbwZ2BKbSQ/kzAbMrb5O44lpm/MmdmiMjC+Hvopors=;
        b=JBns+2PirxTwScpdzMBaFRKIB2z/TxWFNGV+6HCzXgm1Wulw4AjxZ3jDAKwTRVPNZ1
         4o0z2oPWUrUyZ2S1BKwZY7+Igf2lSiILB5IZtT1pyVF2/kfnc2EaC0iKIX7PkB6svvjz
         9ZxF9cOtK7N1Cbm9AoMlvNED3vSWMhjn9KKrsilHSkj4ZNRhnZp/aRQcdaOTDH+by11U
         rs+TBlK0z0VWB0/cCifun+0G7QCwr51IOsPboMQuexxCg7QgSvI3oFdOO/9LHkcHzfw1
         jmj8dPRGuLKdjz+1Qle61FlM+eglfuB4c+q8YsQvZdbbvpE2QMoQDHalHqyXmcwuywZV
         XE0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970802; x=1798575602;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MwbwZ2BKbSQ/kzAbMrb5O44lpm/MmdmiMjC+Hvopors=;
        b=GKJmV2/MgPPvypJTP2EwcT3C0iNG4QarFY4XrkQafCBY1ZTRDSy/WpTPdRN22m8uyV
         vyijCwxbKYlCKBaMRpC+bZaCZ04zLC+ivAdcRoyGG2JWxfHBqxEgor5jdgUZF4RNqyQk
         aqyn4be3MvDAnTur1itZkrctWzlqctwLyLv2ivFhS2UV1ckfqZVR6dSk434BspgV+uKN
         niZNn+OlPqtJ9fjlefJz7TxpSWShCeKLghHA8h9Yfch9FkOwB6cPCbmjh1b77opiUb3w
         M3b59g1nMrlMTHIzVZhxEBMg+pEH5N68jTQzdP6NAzMO04JX3RsmAlNeAZZhX7VA2APF
         m1Gw==
X-Gm-Message-State: AB4q+uEWuHUhRl2PcGmGZzTLqzyZMCN2VygVeuN1gnPRoQYjR3ye7yB6
	GCi1hLyIxxuC+Qwqwv/uXajZMRflJA+MrYurPdFUqt6M+mVmXmC3ykxtyGhq37tf
X-Gm-Gg: AZFdTZdPKbzqXicMBqkcui/IzgEU5cLYtEAHg9+pfIvDSlXenXtat0eP6hsR0Jjj3V9
	T80ilH6xXK3TiJ0hwTvgbU6BPsyKCEPjIxezssHg03Mo8tkIn4WnWZgQzURApIJbfJ+4t9Vfmpm
	t3a4HFqgKgHyasPNoAESvy0vnqdgt5Ek4WTz4fvtbsKsz6klLOosxOudZfZW5QSyQEOLbQrMPlW
	oj0LaO0vf3KKM0tkW98GJGy5EZEtMGD6m38wpeNar8kM/EalOGHO85GDtGOa4N8SFTO/fi7XDTm
	uK+7FI4lgCxBN5TzixvpqA9LcsOh/7Itsb1s7qbqSunR/JNyPE3oCoswBmlj4zxlkaeKsBRRQ/F
	I6pATpDV+kGWel69jOIl0iJO5DNWHAV5cvyZTbhU67iD6JpAzNUtLhE5Y7iTHOj0w1Gmchz0tuu
	/OzUeFvuMfZpPTVFwB8byfRQ38j+oI05fPNpN+zsoWTGBY3osQIX2tfME6+C2gdNJ8XgJal/Hg7
	e8HJTsTXoQ2TMlGMFDBjE42CamZeVWaiqXw9P6CXrDDtXPYnfaHo3rHB4RHwacXw5VqJFjcdlYl
	F6WVNTviwFf7W8TUc/hcj8D3DpcUC46xw0rBAdA+NeVFWFY6ofi0tUJrrZyrZUPuU26lkxDYyJb
	Q7QXXb/EvjdhRkCxEMKJS5t8iccTvjyCzNH/Ncy4xC2tj2ia7uhFS63DPgJmVEQYAyUcd6O0ZHH
	MKHCT6B3Ru
X-Received: by 2002:a05:690c:8:b0:8b8:eff3:b3db with SMTP id 00721157ae682-8b91934eb95mr9275497b3.41.1797970801624;
        Tue, 22 Dec 2026 12:20:01 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2efc9acsm51761897b3.38.2026.12.22.12.19.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:20:00 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Tue, 22 Dec 2026 15:19:59 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:19:53 -0500
Subject: [PATCH 3/7] parisc: iommu-helpers: let iommu_coalesce_chunks()
 fail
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
Message-Id: <20261222-b4-parisc-sba-iommu-v1-3-a170480a6e26@gmail.com>
References: <20261222-b4-parisc-sba-iommu-v1-0-a170480a6e26@gmail.com>
In-Reply-To: <20261222-b4-parisc-sba-iommu-v1-0-a170480a6e26@gmail.com>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>
Cc: linux-parisc@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=5558; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=sqMq2oarU3DNGJ+ngzONah3KYLVbugwOkLF2t9YuL2M=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bqfz1nesi1EVv3w1LWBHSMwfiwN/7wvVFD4V31v2K
 rw/Pv1jx0QWBjEuBksxRZa49Yoss9p2LPU5Lf0LZg4rE8gQaZEGBiBgYeDLTcwrNdIx0jPVNtQz
 BDJ0jBi4OAVgqiOOMjL80VQ8eIOp7yvX9g1s+6zje9pYP2VM5bQwWM/C4hLhc4eX4X+ZQdvJZw+
 1PW81pM+1C8l+HhqbfvRFQmL09fcf1u+PfsUHAA==
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

iommu_coalesce_chunks() has no way to report that the allocation
callback failed, so sba_iommu and ccio-dma panic when they run out of
IOVA space.

If the callback returns a negative value, free the ranges allocated for
the earlier chunks and return -ENOMEM. No pdir entry has been written at
that point, so there is nothing else to undo.

Make ccio_free_range() take a size in bytes, as sba_free_range() does,
so that both can be the free callback.

Neither allocator returns a negative value yet.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/parisc/ccio-dma.c      | 14 ++++++++++----
 drivers/parisc/iommu-helpers.h | 29 ++++++++++++++++++++++-------
 drivers/parisc/sba_iommu.c     |  6 +++++-
 3 files changed, 37 insertions(+), 12 deletions(-)

diff --git a/drivers/parisc/ccio-dma.c b/drivers/parisc/ccio-dma.c
index 2a941258fb4c..782262926a93 100644
--- a/drivers/parisc/ccio-dma.c
+++ b/drivers/parisc/ccio-dma.c
@@ -412,14 +412,15 @@ ccio_alloc_range(struct ioc *ioc, struct device *dev, size_t size)
  * ccio_free_range - Free pages from the ioc's resource map.
  * @ioc: The I/O Controller.
  * @iova: The I/O Virtual Address.
- * @pages_mapped: The requested number of pages to be freed from the
+ * @size: The requested number of bytes to be freed from the
  * I/O Pdir.
  *
  * This function frees the resources allocated for the iova.
  */
 static void
-ccio_free_range(struct ioc *ioc, dma_addr_t iova, unsigned long pages_mapped)
+ccio_free_range(struct ioc *ioc, dma_addr_t iova, size_t size)
 {
+	unsigned long pages_mapped = size >> IOVP_SHIFT;
 	unsigned long iovp = CCIO_IOVP(iova);
 	unsigned int res_idx = PDIR_INDEX(iovp) >> 3;
 
@@ -821,7 +822,7 @@ ccio_unmap_phys(struct device *dev, dma_addr_t iova, size_t size,
 #endif
 
 	ccio_mark_invalid(ioc, iova, size);
-	ccio_free_range(ioc, iova, (size >> IOVP_SHIFT));
+	ccio_free_range(ioc, iova, size);
 	spin_unlock_irqrestore(&ioc->res_lock, flags);
 }
 
@@ -945,7 +946,12 @@ ccio_map_sg(struct device *dev, struct scatterlist *sglist, int nents,
 	** w/o this association, we wouldn't have coherent DMA!
 	** Access to the virtual address is what forces a two pass algorithm.
 	*/
-	coalesced = iommu_coalesce_chunks(ioc, dev, sglist, nents, ccio_alloc_range);
+	coalesced = iommu_coalesce_chunks(ioc, dev, sglist, nents,
+					  ccio_alloc_range, ccio_free_range);
+	if (coalesced < 0) {
+		spin_unlock_irqrestore(&ioc->res_lock, flags);
+		return coalesced;
+	}
 
 	/*
 	** Program the I/O Pdir
diff --git a/drivers/parisc/iommu-helpers.h b/drivers/parisc/iommu-helpers.h
index 0691884f5095..30fa14bc056e 100644
--- a/drivers/parisc/iommu-helpers.h
+++ b/drivers/parisc/iommu-helpers.h
@@ -90,21 +90,23 @@ iommu_fill_pdir(struct ioc *ioc, struct scatterlist *startsg, int nents,
 /*
 ** First pass is to walk the SG list and determine where the breaks are
 ** in the DMA stream. Allocates PDIR entries but does not fill them.
-** Returns the number of DMA chunks.
+** Returns the number of DMA chunks, or -ENOMEM with nothing allocated.
 **
 ** Doing the fill separate from the coalescing/allocation keeps the
 ** code simpler. Future enhancement could make one pass through
 ** the sglist do both.
 */
 
-static inline unsigned int
+static inline int
 iommu_coalesce_chunks(struct ioc *ioc, struct device *dev,
 		struct scatterlist *startsg, int nents,
-		int (*iommu_alloc_range)(struct ioc *, struct device *, size_t))
+		int (*iommu_alloc_range)(struct ioc *, struct device *, size_t),
+		void (*iommu_free_range)(struct ioc *, dma_addr_t, size_t))
 {
+	struct scatterlist *sg = startsg;
 	struct scatterlist *contig_sg;	   /* contig chunk head */
 	unsigned long dma_offset, dma_len; /* start/len of DMA stream */
-	unsigned int n_mappings = 0;
+	int idx, n_mappings = 0;
 	unsigned int max_seg_size = min(dma_get_max_seg_size(dev),
 					(unsigned)DMA_CHUNK_SIZE);
 	unsigned int max_seg_boundary = dma_get_seg_boundary(dev) + 1;
@@ -170,13 +172,26 @@ iommu_coalesce_chunks(struct ioc *ioc, struct device *dev,
 		*/
 		sg_dma_len(contig_sg) = dma_len;
 		dma_len = ALIGN(dma_len + dma_offset, IOVP_SIZE);
+		idx = iommu_alloc_range(ioc, dev, dma_len);
+		if (idx < 0)
+			goto unwind;
 		sg_dma_address(contig_sg) =
-			PIDE_FLAG 
-			| (iommu_alloc_range(ioc, dev, dma_len) << IOVP_SHIFT)
-			| dma_offset;
+			PIDE_FLAG | (idx << IOVP_SHIFT) | dma_offset;
 		n_mappings++;
 	}
 
 	return n_mappings;
+
+unwind:
+	for (; sg < contig_sg; sg++) {
+		dma_addr_t iova = sg_dma_address(sg) & ~PIDE_FLAG;
+
+		if (!(sg_dma_address(sg) & PIDE_FLAG))
+			continue;
+		dma_offset = iova & ~IOVP_MASK;
+		iommu_free_range(ioc, iova - dma_offset,
+				 ALIGN(sg_dma_len(sg) + dma_offset, IOVP_SIZE));
+	}
+	return -ENOMEM;
 }
 
diff --git a/drivers/parisc/sba_iommu.c b/drivers/parisc/sba_iommu.c
index b5c5394d7bed..ff11ec58ffc5 100644
--- a/drivers/parisc/sba_iommu.c
+++ b/drivers/parisc/sba_iommu.c
@@ -1014,7 +1014,11 @@ sba_map_sg(struct device *dev, struct scatterlist *sglist, int nents,
 	** w/o this association, we wouldn't have coherent DMA!
 	** Access to the virtual address is what forces a two pass algorithm.
 	*/
-	iommu_coalesce_chunks(ioc, dev, sglist, nents, sba_alloc_range);
+	if (iommu_coalesce_chunks(ioc, dev, sglist, nents, sba_alloc_range,
+				  sba_free_range) < 0) {
+		spin_unlock_irqrestore(&ioc->res_lock, flags);
+		return -ENOMEM;
+	}
 
 	/*
 	** Program the I/O Pdir

-- 
2.56.1

