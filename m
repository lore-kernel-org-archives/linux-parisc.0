Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970804;
	b=3+PAuZataq9bLRvDpsYXlYh3jUYmA8Dbx6hufuEFclWvQUhfdZGfmh7Fd4IDMcxWL9fN
	 gtMyoeaoQqKESomjbziB5FV2Qb5NaOt8A4iOBc7XiB8F2efBehk1hdR6bPD3WL73LqkuP
	 1yi/MS0l8UpYvKsJM2J6iv2SqUIstwxnTCgcq00xqCx3anw7F4A2NLhl7Dv7EneyaEgpw
	 2O77ROZXkSwOtUvKCDpY2ytZ95rWB0u3rCARwTY3Jz8a31wIT12U/m9kLS+UVgg/P0dRY
	 8GW+kl0OXhWC+YCO4wdG1WNP+VpQ8GqixnBuyqpuGO+hq2ldICu/wslZgrRcx72yuQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=wLJr3QlWGvVQO0a0WfMtUclKs3j1Gg+82RNoTtE2u9c=;
	b=clEgg18UMUxJlEwxTaXU6oDcorFp6GNIDUlPOsQNL28tisIRyIWElYWnHbiTQcVFNEnF
	 0kPRtP/5C4oRdFxbW+ZZsfWV9K2q6V6QC7z2DCSDIJAioxeSsZkE+rLYPwJ+4YL+/MCwd
	 7BNAG5wcw2jeuUwfpI+1kwauI1bNM783FtRibakyREfOmdjFOKOfLnlCYwUMAgkow3oQ9
	 raVWc7RgJmX2v2Dh/cDgjodh56kan1rcCykY8cQVz1+wpzWMrKiYttxWuBckwRYJuxOpo
	 ngUSVM7qNpBDhL6p9LvxrG6wwgwQuuotPGowKispMHaSx3oQlVe+mcjhE9XYomprO/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i9H6SBnG;
	arc=none smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CB97606A33C
	for <linux-parisc@vger.kernel.org>; Tue, 22 Dec 2026 20:20:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CB97606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i9H6SBnG
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-681dc3c31ddso1252035d50.0
        for <linux-parisc@vger.kernel.org>; Tue, 22 Dec 2026 12:20:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970803; x=1798575603; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wLJr3QlWGvVQO0a0WfMtUclKs3j1Gg+82RNoTtE2u9c=;
        b=i9H6SBnG0E8U3kqmLfnviVzkJozObfYPaGeuJO6zmgyCjuxLJvUzxTM+JRxi/3Holc
         DFQ9Klpp1aSAmLjmw4g8hq/bbYDitqeHx01b8iqCIkT327AOtrjt7XQsIdKn4TUJb7HS
         diapVa7jrZ3IZo4W/tMqfiEvUYe8dnPEyYrvDTjaIMRzrwZTQbRfVABVSb5/8cbelZXG
         xHQ6PEp/txsJ0ECfINHoEgaS2SDQwVe90P6lF3EBw1WkOLyTvSvsfi4cFsvOAmwj641/
         69QWVqSWeLmbyfLDMH6MMd8iY+Khlcx0592NsesPl83QdYU+p71HAp9ceDmp3NSVTWRx
         3qIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970803; x=1798575603;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wLJr3QlWGvVQO0a0WfMtUclKs3j1Gg+82RNoTtE2u9c=;
        b=SUJIwDUTuinEU0R/GH7+ZfdS1agro7XkVCpVHXid82jf4pqqikV5I3zS/4vKNVtLa2
         SCoTeBkegR3qF6Bvk3TBIIPKsp5cIx1vFfhw3/CskMs23VTlGRD669l1KoJ8REhwiLk9
         iyCKEfkwYN5SoY34mleZO75kSX2ldZK6uJyvhlSBMrn9cFEvopq2ompsNfpTqixpEd7h
         L0q9o6JO+niQ50uFXryb0TY1epFFu+iwVsMu4X9cUvweRh6NjGqIAIRYInQzSzjfJQO4
         bZGBnhGYQW0DA7mgGbR1dFVe4UrqwhAmSAHCM9b/KPvQtTDkI/5VfpqVGR23TxXEn6cB
         nOfQ==
X-Gm-Message-State: AB4q+uHbxo3rFy4scBKfQp8+LbI9JF9uthxLfbwevb1Igh+IMmv2zwPc
	OeYWx7ehnNWGCT9FeSSwPZYLoDDhTBFgpIRgz7upOg3CnDRYy/1kgrVxW0y72ePW
X-Gm-Gg: AZFdTZeRqiSbI2YgrdEFYvR5ULEeLQ8DMx8csQBodndHo5tDWvQVFT70v7/ICOoKRF/
	LkvEKvCcbajDhlVY8z/WULCXu6l5fqZo9S8GedDTyofyWmqFHu6kgiH6uZDMsWTLXBZwYZJu9LQ
	lkbbm9qFda2JFQ4eZUSKtI9pR2Tg90RuTNMEEJYZItTTJStyx5tSehcJK2Uy5zR41j7FChB92yC
	CPPsZjbVKa+LKwfbKI0T0wwSpirG40yuobivivK0Ruq84jA+9ZQFvkIoZVOs9OplbHH/Rd63FsZ
	ad1JeLsXN25wiiJbSeqYP8N0pw0cF4WvruM2DzMzPBMyFRDNCxRiBahKi27TpVJMONZJ4ldaZBy
	HvFq3wI+p1JAfNVtKAzoMNWYlXVRQYG2PHrS370WvCOLpXtzclQX7By5K0np8FnmmunbhHpOcfQ
	zxYSt5gMK/n23QR2KFZ6NNn02oatuwWLwFqtTczpRX9rHw88YjeDwtQof5vC/1qWjBrbvv4zCb9
	AO+0blQbckzB2OxGh108B1UnC4DDpWUcnc1FsCEsyXz23s7FVogd1NzmXxuRq4rsZTiQcr6qQBN
	WnYC9go67a0SfyWdXUh/NB+FS1KpVo5fxO+IBll91GmZpwrumvB0aFUrqS6z8fBlCFdBW8sEfaq
	4fC00HlK9zIvf5ZlB5uv8goqiOK1+8OffKU2sen8TToVndbRqR8Hki3QmwwBuhq0=
X-Received: by 2002:a05:690e:13cc:b0:682:1298:e7e1 with SMTP id 956f58d0204a3-6821298eb4dmr918906d50.51.1797970803332;
        Tue, 22 Dec 2026 12:20:03 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d91aeaa6sm4573762d50.0.2026.12.22.12.20.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:20:02 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Tue, 22 Dec 2026 15:20:01 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:19:54 -0500
Subject: [PATCH 4/7] parisc: sba_iommu: return errors when out of IOVA
 space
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
Message-Id: <20261222-b4-parisc-sba-iommu-v1-4-a170480a6e26@gmail.com>
References: <20261222-b4-parisc-sba-iommu-v1-0-a170480a6e26@gmail.com>
In-Reply-To: <20261222-b4-parisc-sba-iommu-v1-0-a170480a6e26@gmail.com>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>
Cc: linux-parisc@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=5354; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=ViqMNMsq6gDyEWrZfWDYt4gFheqew4rVzIg7vCOKPSM=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bmfUCkRInhdYVW2wL7055Nu8u2W7LBxDlr04znpY8
 0nFOY3nHRNZGMS4GCzFFFni1iuyzGrbsdTntPQvmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 EMjQMWLg4hSAqXaLZPjNFj3z18HlD8LSmf5cVtzY+Cb0HKPYYbaJi3ckyK3nT94txMjQ9qXolrd
 DUv0Cp7SlbekhMaXrTrjNEsx2tlDbcX/fOyVeAA==
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

sba_alloc_range() panics when the I/O pdir has no room for a mapping,
but dma_map_*() and dma_alloc_*() may fail, and callers must check for
it. With a Radeon HD 4650 (RV730) in a C8000, radeon's GTT (1 GB by
default) is larger than the IOVA space that is left:

  sba_ioc_init_pluto: reserving 512Mb of IOVA space for agpgart

and piglit's tex3d-maxsize panicked the machine:

  Kernel panic - not syncing: ... I/O MMU ... is out of mapping resources
   sba_alloc_range+0xe0/0xe4
   sba_map_single.isra.0+0xb4/0x1b0
   sba_alloc+0x124/0x184
   dma_alloc_attrs+0xbc/0xc4
   __ttm_pool_alloc+0x504/0x8a0 [ttm]
   ...
   radeon_gem_create_ioctl+0x78/0x22c [radeon]

Another run filled the space with TTM pages, and the next SCSI read
panicked in scsi_dma_map().

Return -1 from sba_alloc_range() and turn it into each op's error value.
Log the failure unless the caller passed DMA_ATTR_NO_WARN, as TTM does
for the high-order allocations it can retry with smaller ones.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/parisc/sba_iommu.c | 41 ++++++++++++++++++++++++++++++-----------
 1 file changed, 30 insertions(+), 11 deletions(-)

diff --git a/drivers/parisc/sba_iommu.c b/drivers/parisc/sba_iommu.c
index ff11ec58ffc5..87b0dddec45f 100644
--- a/drivers/parisc/sba_iommu.c
+++ b/drivers/parisc/sba_iommu.c
@@ -454,7 +454,7 @@ sba_search_bitmap(struct ioc *ioc, struct device *dev,
  * @size: number of bytes to create a mapping for
  *
  * Given a size, find consecutive unmarked and then mark those bits in the
- * resource bit map.
+ * resource bit map. Returns the pdir index, or -1 if there is no room.
  */
 static int
 sba_alloc_range(struct ioc *ioc, struct device *dev, size_t size)
@@ -469,8 +469,7 @@ sba_alloc_range(struct ioc *ioc, struct device *dev, size_t size)
 	if (pide >= (ioc->res_size << 3)) {
 		pide = sba_search_bitmap(ioc, dev, pages_needed);
 		if (pide >= (ioc->res_size << 3))
-			panic("%s: I/O MMU @ %p is out of mapping resources\n",
-			      __FILE__, ioc->ioc_hpa);
+			return -1;
 	}
 
 #ifdef ASSERT_PDIR_SANITY
@@ -726,12 +725,13 @@ static int sba_dma_supported( struct device *dev, u64 mask)
  * @addr:  driver buffer to map.
  * @size:  number of bytes to map in driver buffer.
  * @direction:  R/W or both.
+ * @attrs: attributes
  *
  * See Documentation/core-api/dma-api-howto.rst
  */
 static dma_addr_t
 sba_map_single(struct device *dev, phys_addr_t addr, size_t size,
-	       enum dma_data_direction direction)
+	       enum dma_data_direction direction, unsigned long attrs)
 {
 	struct ioc *ioc;
 	unsigned long flags; 
@@ -760,6 +760,13 @@ sba_map_single(struct device *dev, phys_addr_t addr, size_t size,
 	ioc->msingle_pages += size >> IOVP_SHIFT;
 #endif
 	pide = sba_alloc_range(ioc, dev, size);
+	if (pide < 0) {
+		spin_unlock_irqrestore(&ioc->res_lock, flags);
+		if (!(attrs & DMA_ATTR_NO_WARN))
+			dev_err_ratelimited(dev, "out of IOVA space for %zu bytes\n",
+					    size);
+		return DMA_MAPPING_ERROR;
+	}
 	iovp = (dma_addr_t) pide << IOVP_SHIFT;
 
 	DBG_RUN("%s() 0x%pa -> 0x%lx\n",
@@ -807,7 +814,7 @@ sba_map_phys(struct device *dev, phys_addr_t phys, size_t size,
 	if (unlikely(attrs & DMA_ATTR_MMIO))
 		return DMA_MAPPING_ERROR;
 
-	return sba_map_single(dev, phys, size, direction);
+	return sba_map_single(dev, phys, size, direction, attrs);
 }
 
 
@@ -917,7 +924,12 @@ static void *sba_alloc(struct device *hwdev, size_t size, dma_addr_t *dma_handle
 
 	if (ret) {
 		memset(ret, 0, size);
-		*dma_handle = sba_map_single(hwdev, virt_to_phys(ret), size, 0);
+		*dma_handle = sba_map_single(hwdev, virt_to_phys(ret), size, 0,
+					     attrs);
+		if (*dma_handle == DMA_MAPPING_ERROR) {
+			free_pages((unsigned long)ret, get_order(size));
+			return NULL;
+		}
 	}
 
 	return ret;
@@ -975,7 +987,7 @@ sba_map_sg(struct device *dev, struct scatterlist *sglist, int nents,
 	   enum dma_data_direction direction, unsigned long attrs)
 {
 	struct ioc *ioc;
-	int filled = 0;
+	int coalesced, filled = 0;
 	unsigned long flags;
 
 	DBG_RUN_SG("%s() START %d entries\n", __func__, nents);
@@ -987,7 +999,10 @@ sba_map_sg(struct device *dev, struct scatterlist *sglist, int nents,
 	/* Fast path single entry scatterlists. */
 	if (nents == 1) {
 		sg_dma_address(sglist) = sba_map_single(dev, sg_phys(sglist),
-						sglist->length, direction);
+						sglist->length, direction,
+						attrs);
+		if (sg_dma_address(sglist) == DMA_MAPPING_ERROR)
+			return -ENOMEM;
 		sg_dma_len(sglist)     = sglist->length;
 		return 1;
 	}
@@ -1014,10 +1029,14 @@ sba_map_sg(struct device *dev, struct scatterlist *sglist, int nents,
 	** w/o this association, we wouldn't have coherent DMA!
 	** Access to the virtual address is what forces a two pass algorithm.
 	*/
-	if (iommu_coalesce_chunks(ioc, dev, sglist, nents, sba_alloc_range,
-				  sba_free_range) < 0) {
+	coalesced = iommu_coalesce_chunks(ioc, dev, sglist, nents,
+					  sba_alloc_range, sba_free_range);
+	if (coalesced < 0) {
 		spin_unlock_irqrestore(&ioc->res_lock, flags);
-		return -ENOMEM;
+		if (!(attrs & DMA_ATTR_NO_WARN))
+			dev_err_ratelimited(dev, "out of IOVA space for %d sg entries\n",
+					    nents);
+		return coalesced;
 	}
 
 	/*

-- 
2.56.1

