Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970807;
	b=Ce1oeSy+Q2zBkSEdN8aDnE0+m+PmapK/ivreqywJeCdXs+fO2TYyl5FuZxU0SaWMb7q6
	 kNE4hkdJfJVUXuBoeMPBdtwAQbsYy4DB7CXzwuyMrCmoqIZfdCqxHAyM4/wrK0et8FqKu
	 c5QXWCFGiumAKvxwS0i3tFByKT+42P7JbnL0LAMUnyFhMUu2E8AwBy2W8VtZmTJK2T90P
	 tYJjcAEiJNoyI0pPVY5Srnm8ndLycpJBVZxo/DKVuyt7bGo4qFqHpuqIq9kXSMfl0NM6S
	 /vt6vqx4wO3SlzUNr2CZQfeRicwm2Zif9DOzdaMp3LiMjs+oQVR2lVHbU+Ru5NrA8dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=9wHksz6BGhIExRggnZ6whmxSiAukzj8ZRLwkd8WQZ6o=;
	b=wM+2YoDGOInmzKSnYSe2bClUR4UZz1g23uht5pJCwDH7bzXblll5PyXQuRGlQIYX3EDd
	 /w0OUNAk6m2/F8+ZxHCKg1pG1Z0YiUA0IiuFtyamft07wxib+4PFQ3sjK8T3Qj9RztfWj
	 +6D0nc4yZaswEf7lZGGTL0+teabbsgbkuBsjz68AxNE8V448SCb0FOoXUQiscjbbrl48s
	 ZIlmDmcKBNUFdJAdFAx4/AA9KMY/bn+DsgDAubPTdjZZr48kmyiATsZGT8o+7L83QU53M
	 KrkmYCHqkz86EPiYmjH65ESs55QPLOZb6tajSLcQSN/YwpJ2dddXpXXelQKi6iPag+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UZCNnNsb;
	arc=none smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ACBB606A680
	for <linux-parisc@vger.kernel.org>; Tue, 22 Dec 2026 20:20:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ACBB606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UZCNnNsb
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-681ea3db2b7so1086566d50.3
        for <linux-parisc@vger.kernel.org>; Tue, 22 Dec 2026 12:20:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970806; x=1798575606; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9wHksz6BGhIExRggnZ6whmxSiAukzj8ZRLwkd8WQZ6o=;
        b=UZCNnNsbSmaYhC6N7zhoqUx9qVH47wfHAs/TgMgxnwVI27kix08UqjwtCzUvosfQX0
         BF8izhDM8C/IcmTf4AimBRaeAmv0ayRDiouiIt5EKTJ/Vq3z2MWsxK2BvrkiVGn8xbtE
         x+avcXSH40h4389K7fucbnl9dQnwk8sXDZ78pExgmv9TzpceaDtME41LbpCQ8L44Yu4n
         D9D/8hZ94/hrw+MlD1W/3TGzya2XeDkp/nkRKQxlAiW4YJYXfijpk7CU7N7IP2pZHrA4
         XTdm4lCeMZWgZP4gQuEuQF8otldSLtQGtogFqfLG0miCszA4SYbX9r/2w8fPqH2VuKpn
         vIjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970806; x=1798575606;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9wHksz6BGhIExRggnZ6whmxSiAukzj8ZRLwkd8WQZ6o=;
        b=hglqFlZ1uRQ9fwdB4MAnbkzIWeJPXWDBCIF1piplwi3Qqqe3/1WyR1cydm2ZzzZScs
         eIhN6vVpoGvUxKjCWd49KJ7gAvVO+Uo3vC6kqtUvPmVfG/AwePITwDKHW5wkEGqHIwyl
         7yrNjpzl6ef6snny19JJpqiAZsuI4E6erBwCHGk9S0MI2RnYD9DCsWD/Un9S/tbnFgZO
         4nf9HufDn2ZGmThpGjF/A6N+CmjmdfJ1uXDmZJxCa0FtnHOZbDlT2ROnhCXPl6yLo3Sk
         eql39F/xxA6oCsLz7vAwILF3n+ZEu881IhJ3N76P+9WtLGxQ6VXwGCvmcRN467FHWj7Q
         Xnlg==
X-Gm-Message-State: AB4q+uFTST2h+MOVh3AU+1m91Jztn8nlZJACvWF315VoAVfqC+NoS+Qy
	xU/+l5rdf3q3lAb3jIavtWSQEJORKrmzmUtNhs2oCH9bXwFa0IIGQJboPGWl914H
X-Gm-Gg: AZFdTZcJTo5Hq6/x24300jalmTHUV5MfxDHtFmnJvwv2bgrAELWRIhmn2efDGjYi1Md
	YW+NjK7/Aeqw6TF3YPvsV+s5XNLepZoTtcjn0oUOj4Dizcx4KL2hofN7iFYafUiHj3+2wHY55fB
	4B51GtSAl/sR2rL3PZQ3TMpYYSpe65hKi/C/O8WNXnUK7qHuSEmj5kf1t+KGwUmBw5TvSnadyxF
	0tBgC1/OWPxNfgU7l89HVT0vuN0cfJOU7Y2DsGKSS7zq/1yrNvMxsEQYjbZh4yaPcF8h55lDf9R
	jy5cQcI8PWOMxAIvwIIaqHYEOiBdGcorbzFnaKw2OAxgKsnPQzGaeKr/NFkD1Yy2ctR3KMkM+7Y
	DIxex+LzcyO8iDopI5pCDMo82FFyIoVxIlWs2Yp70chS2NQfxaiyLewWZUNXvGLnrrH/v+ij5FX
	Jo1mFY4dsMt+QiUcyMmxeXAgah35icWBiCkL7oCJm1ub9cbaugyIYrJsb1+IwwFLuavNo9qRzGZ
	7O6F2uKKMQrS9jEqLJOQdOjrGq5JKcWXShLFRDPleBl3JzvbgvauQKvFxwssLhrbTJW3V4ABBal
	gh0TFmEEc//4bEN2Ta2AISzE51CQidUmZKNm4tBl/mwlrTe56KdZGbXO/GkDDx735T63x8tVYfy
	LMpVye5iJ7jRyQVHOuVdmGq8hIbyhqYUJyjEwYObEgBzIlIdsShZw9sUKuUGDj74=
X-Received: by 2002:a05:690e:118a:b0:67d:b34c:9f07 with SMTP id 956f58d0204a3-6820eb7d626mr988974d50.78.1797970806199;
        Tue, 22 Dec 2026 12:20:06 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681e24219a8sm4071310d50.21.2026.12.22.12.20.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:20:05 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Tue, 22 Dec 2026 15:20:04 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:19:56 -0500
Subject: [PATCH 6/7] parisc: sba_iommu: release delayed frees before
 failing a mapping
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
Message-Id: <20261222-b4-parisc-sba-iommu-v1-6-a170480a6e26@gmail.com>
References: <20261222-b4-parisc-sba-iommu-v1-0-a170480a6e26@gmail.com>
In-Reply-To: <20261222-b4-parisc-sba-iommu-v1-0-a170480a6e26@gmail.com>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>
Cc: linux-parisc@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2321; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=i465hP9QSGk6uroGCHvKtVb3BleJ0zjs3jb7YRb/GPc=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bmcsVVNllfqqvzg7dX5W+bkEBp1mPzH7iuAJa+4qh
 DUIxT/qmMjCIMbFYCmmyBK3XpFlVtuOpT6npX/BzGFlAhkiLdLAAAQsDHy5iXmlRjpGeqbahnqG
 QIaOEQMXpwBM9fPFjAxTPwtPdltsHn6tlMXdOqxX6fDMY7WBQpo2p76ZVnpWVfxhZLgikNhg9k/
 xi9onESm1husP5PP4fu/lSnObfpmn0b79CiMA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

sba_unmap_phys() keeps up to DELAYED_RESOURCE_CNT - 1 unmapped ranges
marked busy until it has enough of them to flush with one PCOM read. A
mapping can fail while the space it needs is held there.

Release them and search once more before giving up, as the ia64
sba_iommu driver did.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/parisc/sba_iommu.c | 33 +++++++++++++++++++++++----------
 1 file changed, 23 insertions(+), 10 deletions(-)

diff --git a/drivers/parisc/sba_iommu.c b/drivers/parisc/sba_iommu.c
index b8c624451ad5..b7d5f4712681 100644
--- a/drivers/parisc/sba_iommu.c
+++ b/drivers/parisc/sba_iommu.c
@@ -486,6 +486,21 @@ sba_free_range(struct ioc *ioc, dma_addr_t iova, size_t size)
 }
 
 
+#if DELAYED_RESOURCE_CNT > 0
+/* Free the ranges whose release sba_unmap_phys() delayed. */
+static void
+sba_free_saved(struct ioc *ioc)
+{
+	while (ioc->saved_cnt) {
+		struct sba_dma_pair *d = &ioc->saved[--ioc->saved_cnt];
+
+		sba_free_range(ioc, d->iova, d->size);
+	}
+
+	READ_REG(ioc->ioc_hpa + IOC_PCOM);	/* flush purges */
+}
+#endif
+
 /**
  * sba_alloc_range - find free bits and mark them in IO PDIR resource bitmap
  * @ioc: IO MMU structure which owns the pdir we are interested in.
@@ -507,6 +522,12 @@ sba_alloc_range(struct ioc *ioc, struct device *dev, size_t size)
 	pide = sba_search_bitmap(ioc, dev, pages_needed);
 	if (pide >= (ioc->res_size << 3)) {
 		pide = sba_search_bitmap(ioc, dev, pages_needed);
+#if DELAYED_RESOURCE_CNT > 0
+		if (pide >= (ioc->res_size << 3) && ioc->saved_cnt) {
+			sba_free_saved(ioc);
+			pide = sba_search_bitmap(ioc, dev, pages_needed);
+		}
+#endif
 		if (pide >= (ioc->res_size << 3))
 			return -1;
 	}
@@ -867,16 +888,8 @@ sba_unmap_phys(struct device *dev, dma_addr_t iova, size_t size,
 	d = &(ioc->saved[ioc->saved_cnt]);
 	d->iova = iova;
 	d->size = size;
-	if (++(ioc->saved_cnt) >= DELAYED_RESOURCE_CNT) {
-		int cnt = ioc->saved_cnt;
-		while (cnt--) {
-			sba_free_range(ioc, d->iova, d->size);
-			d--;
-		}
-		ioc->saved_cnt = 0;
-
-		READ_REG(ioc->ioc_hpa+IOC_PCOM);	/* flush purges */
-	}
+	if (++(ioc->saved_cnt) >= DELAYED_RESOURCE_CNT)
+		sba_free_saved(ioc);
 #else /* DELAYED_RESOURCE_CNT == 0 */
 	sba_free_range(ioc, iova, size);
 

-- 
2.56.1

