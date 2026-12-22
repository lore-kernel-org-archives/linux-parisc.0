Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970806;
	b=4t6zmoTf3rGyzFLe42NFqCl/fyhDEklWQs+mUNkrfRX6qa6cQSa46TFzonI/+VFdLB6K
	 1U/SBoLUg149uqBE3fXH5SjDPZyZbR7/YDIsK8c61P3zKmQbxDYuN/b4VxWNWQmEJ4JxC
	 mW8xRo7TuEtitmPEoicWX5ugFjFkQn5gUwmC/K6LjlX1L5De47Ft88dwxvJzxHfqDBMuG
	 YOmysdGuMNWUNOD3VR7ZY2VzDruNTiS46A7RZuFF/OEyP9duVMbWRPTOo30DLgUY6OKZz
	 EFVQyHzrBRQzWM5o79Sqxt8rJzcGSdmxNhAlQFPlBDRODHypFfQSC6QDo4KeJvRo2VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=jrEgdw6sfP7sNswSEPjSeLcrrzvdcVkVzno1hyYyF8E=;
	b=k7poWVI3NTrjagH55wHRfq9qh1OrNKHqLYooNAc8F7jeBtsu3oeDjtSy/9bp8ttsJfW8
	 OxufDA3iUKhQBTMuwBa9MKuJUYU1t8nM0IZAU2Nqqn+ruANJ2Eq+ZJisXe+C0+ZgEZ6QD
	 nw57CjZQavVqoeUr3OXTS+Z0A4e7WBRUKHJtJvud+7kZgUS0o4N/tilZtaux9HddIHd4i
	 SWMWWTzUYEA+fs4zrWw5NG0M5RM2ftBXLmM5Rs9DJoOBAN/mRGujIY5VDoBK4PhOE63Fa
	 kHRGbDwNskG4JMNodocAeo7MgBUCNcvHV//PFUHKRL581L6iRlZI+YICZRX0aWkm4JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uAg1VzTx;
	arc=none smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C5C6606A33C
	for <linux-parisc@vger.kernel.org>; Tue, 22 Dec 2026 20:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C5C6606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uAg1VzTx
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b8fc7740fcso11393157b3.2
        for <linux-parisc@vger.kernel.org>; Tue, 22 Dec 2026 12:20:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970805; x=1798575605; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jrEgdw6sfP7sNswSEPjSeLcrrzvdcVkVzno1hyYyF8E=;
        b=uAg1VzTxIHoyHC6f8rQtWAZGClC7cUm+3wScAE8VEH/M3M/bjxU8XmJo/zAHA2dBC4
         ACz9TFs7f6qFEg8X5EBedai+Q0xsytTGn/EbDwoI11jAvSnovq/diC6jusOrORRLXVvk
         j2JQ7qPJLq58ssaaIUoQCw+p8dec8V6QaDnaG38ZQ1Ia8AAivEi9RqJ+g/Hi0gUM4US1
         kvr8BZdmhlW5AVnsEFmzEiwmifEsVxCirolWDlE3QQa+aZ4nYAxmmA3VtjJOEVQVDORZ
         LggEi8KtSw145DfJ0s2rWFx695Ll34MXTXqK0v3aj58ZoJor0ISiDZGttpcdkDyNwNB8
         /8/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970805; x=1798575605;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jrEgdw6sfP7sNswSEPjSeLcrrzvdcVkVzno1hyYyF8E=;
        b=u0Pd5UST/YAu8VDWoWUUtKl9lxwJsBCkXUxNm7UmnMKreT4P7xeXAH433Jo9+Uj8o/
         Do4J8yDPthHIjeiqSDZoemPpKEvkSXKfb+ho1ofbMGH1ms9Wq+E3PHbpZZClK+YYT5XP
         k+OcOG6RwdCL8vcGEONMc/kk1THdGO/g+53/7lopLCzhrqc7YmfuAOhpquAHoSg1KTxT
         qke/MXnChZ5zFzic6gSx94EF2ndF6IoE1CnburzXTXjIfjwHK+IIxsLF8jG9VpUYbKK7
         laQ1STq1PiZmc4zfUY92Rtd9LCBQ3aor2EnCvlPIoCQZ0toEc4tCUfU0avzWuPwA+R+N
         5K/A==
X-Gm-Message-State: AB4q+uE1xdxhEMEXW0gTTAmvWuAo+9NVtQxZ5A+ityugC8PeiWDnKaix
	0Koc/DzZ0MG/mhwWZUlUB7CphR5hyuk2JnkBeU25VyrqbVsP4pG5udArSqV0NXxx
X-Gm-Gg: AZFdTZdeT2m44DWOPOJXIA76UneyaOdCk95cPlQXJDo+MLULa1eaDp1tZCzGD76hQJU
	gnBp6w1/1bayGog9K94ECk/if4ThhoJP0aUSoMVEzkw8wP60VDLxef4pGhw1PYte+KMSPZBIVbc
	I/2IBEjTkah4fQXtqFvRDk4t3vpZohd8wQFQ/A4GKquS1d4raaoW+LSfVAum9Z/uAYWpgvsqS19
	g6AUrAJ5/zR/YHAUGZES4BwagPghRzIceKymRRyPPJ647CDP0LdeL1gms0UgO5cK8/b8rxk4sfr
	DHA/OrdSnNM9AnGPEabGlT3fNe/A5qA131UtTmNSF9LDJtW61Fmibu9m//HV3LoM0oYuk5AXUo2
	dGU/3zwsLuW72AulFMlJFMBNhnt/bckty4zscrkKFAj+ojuvgAQ5XqLkgJYSRr5HBsdi+J1ce71
	qCvya9tX/S/sGpM/TthCZ1PWSmVsyiI611ME6DveSlRkI7J3ZeNOJDBe8V1SjAj9c+QlnXFVnZe
	3jafacWND94WT33U1oc0T19W+66FC5GATheplNin2XQ5UT7xYRunNFyA43Zdz53zBLkAKfoKdV6
	Db9UduUOqTAQnkw/iLIDe5Cv/EBuGF1C0qLnMHMSyx1N3F2z+LCTunh+59pg1bmyxVxtIf66Nl0
	ogNbkJOBLq9LN2D6y7PZMOWi3+fcAutdgGTCOHZrgEaCSRQNnLJf8hbvLG/IoaX576N1bja3mbe
	swv0cdDc2D
X-Received: by 2002:a05:690c:a20f:20b0:8b8:f9a5:5998 with SMTP id 00721157ae682-8b919354485mr9874897b3.46.1797970804759;
        Tue, 22 Dec 2026 12:20:04 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b903e13000sm30044307b3.43.2026.12.22.12.20.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:20:04 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Tue, 22 Dec 2026 15:20:03 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:19:55 -0500
Subject: [PATCH 5/7] parisc: sba_iommu: move sba_alloc_range() below
 sba_free_range()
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
Message-Id: <20261222-b4-parisc-sba-iommu-v1-5-a170480a6e26@gmail.com>
References: <20261222-b4-parisc-sba-iommu-v1-0-a170480a6e26@gmail.com>
In-Reply-To: <20261222-b4-parisc-sba-iommu-v1-0-a170480a6e26@gmail.com>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>
Cc: linux-parisc@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3474; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=NblrTAWo1THfd1LHYt4uhhLhBt1O3oHkbAI6hOb/jEY=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bmd0lDw/+3jR54dbz1xK/PFuZvneeyvPflG/7hxXe
 LRMcNaJ0o6JLAxiXAyWYooscesVWWa17Vjqc1r6F8wcViaQIdIiDQxAwMLAl5uYV2qkY6Rnqm2o
 Zwhk6BgxcHEKwFRbxzIynPjsNbHtxuHXz/vX7mjedOutse50pp6WZecmr/1y/6oGlynDPwuPm5L
 CH1OZHt8R+HXRaeKtlgrtvYYbTI2+V+t90lr8hREA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

The next patch makes sba_alloc_range() free ranges when it runs out of
space. No functional change.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/parisc/sba_iommu.c | 78 +++++++++++++++++++++++-----------------------
 1 file changed, 39 insertions(+), 39 deletions(-)

diff --git a/drivers/parisc/sba_iommu.c b/drivers/parisc/sba_iommu.c
index 87b0dddec45f..b8c624451ad5 100644
--- a/drivers/parisc/sba_iommu.c
+++ b/drivers/parisc/sba_iommu.c
@@ -447,6 +447,45 @@ sba_search_bitmap(struct ioc *ioc, struct device *dev,
 }
 
 
+/**
+ * sba_free_range - unmark bits in IO PDIR resource bitmap
+ * @ioc: IO MMU structure which owns the pdir we are interested in.
+ * @iova: IO virtual address which was previously allocated.
+ * @size: number of bytes to create a mapping for
+ *
+ * clear bits in the ioc's resource map
+ */
+static void
+sba_free_range(struct ioc *ioc, dma_addr_t iova, size_t size)
+{
+	unsigned long iovp = SBA_IOVP(ioc, iova);
+	unsigned int pide = PDIR_INDEX(iovp);
+	unsigned int ridx = pide >> 3;	/* convert bit to byte address */
+	unsigned long *res_ptr = (unsigned long *) &((ioc)->res_map[ridx & ~RESMAP_IDX_MASK]);
+
+	int bits_not_wanted = size >> IOVP_SHIFT;
+	unsigned long m;
+
+	DBG_RES("%s( ,%x,%x) %x %x %p %lx\n",
+		__func__, (uint) iova, size,
+		bits_not_wanted, pide, res_ptr, *res_ptr);
+
+#ifdef SBA_COLLECT_STATS
+	ioc->used_pages -= bits_not_wanted;
+#endif
+
+	/* ranges of more than BITS_PER_LONG entries start word-aligned */
+	while (bits_not_wanted > BITS_PER_LONG) {
+		*res_ptr++ = 0UL;
+		bits_not_wanted -= BITS_PER_LONG;
+	}
+
+	/* 3-bits "bit" address plus 2 (or 3) bits for "byte" == bit in word */
+	m = RESMAP_MASK(bits_not_wanted) >> (pide & (BITS_PER_LONG - 1));
+	*res_ptr &= ~m;
+}
+
+
 /**
  * sba_alloc_range - find free bits and mark them in IO PDIR resource bitmap
  * @ioc: IO MMU structure which owns the pdir we are interested in.
@@ -501,45 +540,6 @@ sba_alloc_range(struct ioc *ioc, struct device *dev, size_t size)
 }
 
 
-/**
- * sba_free_range - unmark bits in IO PDIR resource bitmap
- * @ioc: IO MMU structure which owns the pdir we are interested in.
- * @iova: IO virtual address which was previously allocated.
- * @size: number of bytes to create a mapping for
- *
- * clear bits in the ioc's resource map
- */
-static void
-sba_free_range(struct ioc *ioc, dma_addr_t iova, size_t size)
-{
-	unsigned long iovp = SBA_IOVP(ioc, iova);
-	unsigned int pide = PDIR_INDEX(iovp);
-	unsigned int ridx = pide >> 3;	/* convert bit to byte address */
-	unsigned long *res_ptr = (unsigned long *) &((ioc)->res_map[ridx & ~RESMAP_IDX_MASK]);
-
-	int bits_not_wanted = size >> IOVP_SHIFT;
-	unsigned long m;
-
-	DBG_RES("%s( ,%x,%x) %x %x %p %lx\n",
-		__func__, (uint) iova, size,
-		bits_not_wanted, pide, res_ptr, *res_ptr);
-
-#ifdef SBA_COLLECT_STATS
-	ioc->used_pages -= bits_not_wanted;
-#endif
-
-	/* ranges of more than BITS_PER_LONG entries start word-aligned */
-	while (bits_not_wanted > BITS_PER_LONG) {
-		*res_ptr++ = 0UL;
-		bits_not_wanted -= BITS_PER_LONG;
-	}
-
-	/* 3-bits "bit" address plus 2 (or 3) bits for "byte" == bit in word */
-	m = RESMAP_MASK(bits_not_wanted) >> (pide & (BITS_PER_LONG - 1));
-	*res_ptr &= ~m;
-}
-
-
 /**************************************************************
 *
 *   "Dynamic DMA Mapping" support (aka "Coherent I/O")

-- 
2.56.1

