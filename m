Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970809;
	b=m2IGsFplPIAD5xQfgMFownnJIILj9IImdlZ6ctqokSqgm1npifFqiEsaeSfJUzdVPU3J
	 oW+0AKMgnL6lrxxNI5rMeyrUrBPo1FFHJN3Skp0HRCYJKuRuQWl0EXi8M5cWhVl/LwZ3G
	 zTlrXEsXyJlghWBgviODYdDKc3tl+xPaO3PZvsx7tvkEuns9Xz6LeXWs+f0LxoLGbklVy
	 ZdKjlvGpXc4P/3cMdfmdcj2lV3St+TGtmYzC8mb+m62MR7oCIIE433eP3MpWUuL8k9sXR
	 x7xA6PtX8y4yYzExLn9Is9NE56GNujHbsBBvC+98schueA0Yl4A7Dya4MHDSLmK3YkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Kt0sDURrwBQdtS7fAlztk4WM+ypb/0G26u2F3+hJ/NU=;
	b=szzdpBR5SYXyB6XT2lUbkA6l33vQ0HXg1/kSuI6X4xMwOlUOSiL0XBtaDq02EbQcahCT
	 PKDqwIRgXHG1Ig4lu3WjLTIWBF1fkVYXzAz2xYye9NSvvM1eDrda97DnX4wn5I4RmUS1x
	 fMbUx2SDWOHgB+h+bq3AG56k6OzjdEr0fvaO6NX2p83LKmRaomjQI9pmPDeZdHBNADt1E
	 Mo8/uZbmJwBi0eUHcn8C4eDjG1gX9BFaceT7pEx1qo75de36Fl0OruVLlyyYOD/t0juM2
	 OQWdSqU/CED85LmXgsIAfFHJ9qNhX1Keb4HDnPAtyFlF8kM4xL3ju8kqjpPe0IV/pnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F9GxfEmq;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B4B2606A338
	for <linux-parisc@vger.kernel.org>; Tue, 22 Dec 2026 20:20:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B4B2606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F9GxfEmq
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b8f37c79b2so12550647b3.1
        for <linux-parisc@vger.kernel.org>; Tue, 22 Dec 2026 12:20:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970808; x=1798575608; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kt0sDURrwBQdtS7fAlztk4WM+ypb/0G26u2F3+hJ/NU=;
        b=F9GxfEmqtQtfv+uCJhoD2aT1vLkUFWJz19fp10rt/41Cjv7aBPA0XE8zv/DKg14xLF
         d8BbTJxH6hS4ftwEuAQiLEw5vKv9bTRdDYs2syLdWqjM7gURl214xIqzrBHephYeS+zk
         7cdkvtrnfz6VpX6mM1KfrJX5LyE0V0gugPBVOXI8OabnpLtfiFXkP2vNK3B79cg4ixko
         AJNjecem1SFs9aBLRLbIoTr9LaWcoRgQltZCo45Z7Dv3ihZByX6NsZN5Y+ob4MgfdbnR
         6yCRt6mdK7bWk+yQw4fqZmM/EowJc2Ym1nL6lExcaJRYhBFcknzqAZytGM0AJsy1XKZo
         jUQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970808; x=1798575608;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kt0sDURrwBQdtS7fAlztk4WM+ypb/0G26u2F3+hJ/NU=;
        b=nX3/YrgOciYRV4Ok3cNttxL1v7ftEGmDZbmYDdU9VlloN/bMjhMPnPIS6ngKGhITY3
         /AvDV8+yRwmiiNpoT7M129RJaEz/GOBTBJ0sASXfrDCO1keysHWW9y7YMOaeNWYysaU3
         K1tYU1JiWmL+S3qeaxGToNG6whjS9PlVRwVz/cde2Y2z/CpTdSvMKtVgTJtnzkOspF9s
         ZU2NKODmOjvWXvta2KyveEEFxOdv3AEYKqrKwlVIdQfg7E7CvQLWbn8GwQgP0adThJjI
         JyTWNQmThunet0/eZhXPShff04RQ3hYcoePUc3EYcYaIfHweMJwhfiAH3bdh1NKX7Dhe
         KO2Q==
X-Gm-Message-State: AB4q+uFnyJv5nUIG3p8QG0DI7Ttc5PoHcXaJuyTtkccMpjMR4jUmdpV0
	XdHLytkM+wt/lRCNvKe9kU/RAEUlUHBBI0YQUYqn/IuARrNSIRsve5mTgt6a4Ekk
X-Gm-Gg: AZFdTZeEmoTn+Esw5OFBTAeQ0oV5PWyNhrk2P412hhLXHzcX3U8nklZ2vfohOD2roxw
	jiWJVjU3XpJZSJt345HmuJAqFNMCssTK2GauXXUKsSb4O0VzyV8iCLeJgSumxMbT3cH06r8Hkf+
	XNOfIOrHXh/Ji/XOYl+6KGEE4KXrb8BG0jgAWOb110/TepbCeXnncnBAFjcDkyed9EfajgtD1r2
	p7zGe33pQ9QusZbZSUTFKXA7L6fOCYdNLD75fbjPy9+7gv0oNdssM+c08yobDhty+N3A2wZVAaY
	J3xIoQYzwcuurF8VA6Q/i2E2mDNyTRx4sQFVH/jxzVNyDMPT2vUc6CjX/klG/rM12C6JGxVQJJm
	GHLq53xzHNxs5jijopXFuipgniGeJXN0HEfcciVQdbXHZbsB/jlSC2Ap5rSidamne0QKE22wY+y
	YKsugL4oawTQgNDOR4uYNjIodXpArHD8ZAeIEI5CBizPY4gLsjSw+AsPHsYLhmaoxVF+BH8ZHhD
	cs++enfNBqTxm4yNc/c9/aB+DFDiBZNtFuLe7ZGpoZBCGYNy/HInWMdy59L3vt7WRf0iUk6LLjG
	kQ00nODpy1m0yvaVbfP7e3L+ZmDTcYcoE9ieBQRoj6T3j5S3vsw5xK+Tp4auxTvKR/lE6SqZXY3
	FiJoTX7oUvJrMrXOqjDgDWSRu2uv0/bZM1oi+Qy1IIxQ1eRIzwt0QygUM2Vrlx5A=
X-Received: by 2002:a05:690c:6a0c:b0:8b3:50a5:b787 with SMTP id 00721157ae682-8b911c719bdmr16710677b3.33.1797970807841;
        Tue, 22 Dec 2026 12:20:07 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ed99d1sm52334047b3.32.2026.12.22.12.20.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:20:06 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Tue, 22 Dec 2026 15:20:06 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:19:57 -0500
Subject: [PATCH 7/7] parisc: ccio-dma: return errors when out of IOVA space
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
Message-Id: <20261222-b4-parisc-sba-iommu-v1-7-a170480a6e26@gmail.com>
References: <20261222-b4-parisc-sba-iommu-v1-0-a170480a6e26@gmail.com>
In-Reply-To: <20261222-b4-parisc-sba-iommu-v1-0-a170480a6e26@gmail.com>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>
Cc: linux-parisc@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4181; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=/iEEHEhB1WTEJlo36XiL3MePOkWt7ouYh2WzXZZvpC4=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bmeYBvrOdknrL7C/Exp35Mz973Gb7l8ImhE84VJB2
 AyXne+5OyayMIhxMViKKbLErVdkmdW2Y6nPaelfMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 IZChY8TAxSkAVx3N8Ffg1rHsm2cve/m5i104JFsn7D7T57SOxam0e/ttftotPq3P8E/j1e9Wh/d
 3nB4L5z8LNr2RJnLLZ1Xu9zWxXJ3HRVccdOUBAA==
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

ccio_alloc_range() panics when the I/O pdir has no room for a mapping,
as sba_iommu did. Return -1 and turn it into each op's error value, and
log the failure unless the caller passed DMA_ATTR_NO_WARN.

Compile-tested only.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/parisc/ccio-dma.c | 37 +++++++++++++++++++++++++++----------
 1 file changed, 27 insertions(+), 10 deletions(-)

diff --git a/drivers/parisc/ccio-dma.c b/drivers/parisc/ccio-dma.c
index 782262926a93..05be7099f6f3 100644
--- a/drivers/parisc/ccio-dma.c
+++ b/drivers/parisc/ccio-dma.c
@@ -278,8 +278,8 @@ static int ioc_count;
 
 /*
 ** Don't worry about the 150% average search length on a miss.
-** If the search wraps around, and passes the res_hint, it will
-** cause the kernel to panic anyhow.
+** If the search wraps around, and passes the res_hint, the
+** allocation fails anyhow.
 */
 #define CCIO_SEARCH_LOOP(ioc, res_idx, mask, size)  \
 	for (; res_ptr < res_end; ++res_ptr) { \
@@ -324,7 +324,8 @@ static int ioc_count;
  * I/O Pdir...
  *
  * This function searches the resource map of the ioc to locate a range
- * of available pages for the requested size.
+ * of available pages for the requested size. Returns the pdir index, or -1
+ * if there is no room.
  */
 static int
 ccio_alloc_range(struct ioc *ioc, struct device *dev, size_t size)
@@ -378,9 +379,8 @@ ccio_alloc_range(struct ioc *ioc, struct device *dev, size_t size)
 		       __FILE__,  __func__, pages_needed);
 	}
 
-	panic("%s: %s() I/O MMU is out of mapping resources.\n", __FILE__,
-	      __func__);
-	
+	return -1;
+
 resource_found:
 	
 	DBG_RES("%s() res_idx %d res_hint: %d\n",
@@ -708,12 +708,13 @@ ccio_dma_supported(struct device *dev, u64 mask)
  * @addr: The physical address of the DMA region.
  * @size: The length of the DMA region.
  * @direction: The direction of the DMA transaction (to/from device).
+ * @attrs: attributes
  *
  * This function implements the pci_map_single function.
  */
 static dma_addr_t 
 ccio_map_single(struct device *dev, phys_addr_t addr, size_t size,
-		enum dma_data_direction direction)
+		enum dma_data_direction direction, unsigned long attrs)
 {
 	int idx;
 	struct ioc *ioc;
@@ -743,6 +744,13 @@ ccio_map_single(struct device *dev, phys_addr_t addr, size_t size,
 #endif
 
 	idx = ccio_alloc_range(ioc, dev, size);
+	if (idx < 0) {
+		spin_unlock_irqrestore(&ioc->res_lock, flags);
+		if (!(attrs & DMA_ATTR_NO_WARN))
+			dev_err_ratelimited(dev, "out of IOVA space for %zu bytes\n",
+					    size);
+		return DMA_MAPPING_ERROR;
+	}
 	iovp = (dma_addr_t)MKIOVP(idx);
 
 	pdir_start = &(ioc->pdir_base[idx]);
@@ -780,7 +788,7 @@ ccio_map_phys(struct device *dev, phys_addr_t phys, size_t size,
 	if (unlikely(attrs & DMA_ATTR_MMIO))
 		return DMA_MAPPING_ERROR;
 
-	return ccio_map_single(dev, phys, size, direction);
+	return ccio_map_single(dev, phys, size, direction, attrs);
 }
 
 
@@ -856,7 +864,11 @@ ccio_alloc(struct device *dev, size_t size, dma_addr_t *dma_handle, gfp_t flag,
 	if (ret) {
 		memset(ret, 0, size);
 		*dma_handle = ccio_map_single(dev, virt_to_phys(ret), size,
-					      DMA_BIDIRECTIONAL);
+					      DMA_BIDIRECTIONAL, attrs);
+		if (*dma_handle == DMA_MAPPING_ERROR) {
+			free_pages((unsigned long)ret, get_order(size));
+			return NULL;
+		}
 	}
 
 	return ret;
@@ -924,7 +936,9 @@ ccio_map_sg(struct device *dev, struct scatterlist *sglist, int nents,
 	if (nents == 1) {
 		sg_dma_address(sglist) = ccio_map_single(dev,
 				sg_phys(sglist), sglist->length,
-				direction);
+				direction, attrs);
+		if (sg_dma_address(sglist) == DMA_MAPPING_ERROR)
+			return -ENOMEM;
 		sg_dma_len(sglist) = sglist->length;
 		return 1;
 	}
@@ -950,6 +964,9 @@ ccio_map_sg(struct device *dev, struct scatterlist *sglist, int nents,
 					  ccio_alloc_range, ccio_free_range);
 	if (coalesced < 0) {
 		spin_unlock_irqrestore(&ioc->res_lock, flags);
+		if (!(attrs & DMA_ATTR_NO_WARN))
+			dev_err_ratelimited(dev, "out of IOVA space for %d sg entries\n",
+					    nents);
 		return coalesced;
 	}
 

-- 
2.56.1

