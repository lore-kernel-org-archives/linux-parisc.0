Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970837;
	b=pzwXvqNvgQj5fjc5ZdphfdFsdoRbgwDWX0xarzjdDUrECiGjyXjlOGWd10aI7Bovbuf6
	 F+bqR4mj+poive/6pnpMD2JcpoOGtIhbRp7IaBO0ZUT0kd/lAR+Uf2nQNVd1wdQwTQGRu
	 zTFAq7PxH9W6ZnrFckLzaztxvwWhWrAoZ11jTeLGtfxubCxe56qxEKdNVFfyxTVucMyXT
	 jV5MK8xEFd3vmGd2C+Z80O42zL6SAkKDeOjSNBS8zMocZ3n6n6aeN7qC1zL9O02/V7n1U
	 HTt8s+z4cUC8ke830JrmXNHvidtRppHbMdRnBY/SWjkyTlVKPajYHJwKsZ+5hk2b1gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=LZWukcH3B/EDn+p+tT6JZ9wcDFXB1ZwIOBWNvUBrOnA=;
	b=rR7yTdMXZKghbySoS22WjP83+mxXkaMYHR71i3m5q60NoFg+JDdvDiBuQnYXElgBMx8j
	 sID0tPZs+kBHqQ4Nq3EfqrHNBDggVmeFHDSDlnTB7btsy5Qcq7pAsQ4YOq6/SyhNPmKJY
	 xGAvGp2SOE+NluhRJfnzg9enPPBep7wjbx3Lr0Ot+jSPmodNglVpLXUQvwOPIIqWXiDzS
	 3n+RDIk9MP0FpS41OAKYnLnZ1u47o1eMC7pwWVJmzVRWeOhKl9bdsRt0SyeBfL1rn9PcO
	 eQni3gvQftI7eOmn0qSugOOe5oWRMKEdLjyXpSWSHnSGCwuMXdSxYw0FOQ0Q9IlPhsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BY19lIDi;
	arc=none smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1823B606A33C
	for <linux-parisc@vger.kernel.org>; Tue, 22 Dec 2026 20:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1823B606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BY19lIDi
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-681fc996204so1174638d50.0
        for <linux-parisc@vger.kernel.org>; Tue, 22 Dec 2026 12:20:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970835; x=1798575635; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LZWukcH3B/EDn+p+tT6JZ9wcDFXB1ZwIOBWNvUBrOnA=;
        b=BY19lIDipQOyVbNwnHq4Qwr/a9Js3LONPTsQJewo57zbgjihZHJwCWUof7sdHRuWzo
         ZnFDFPjJOHh9bqOd3KjAVXvXvyWFdude/g25zEMknPAhAWGUOG8cl/OgAOWroHJ7nPbH
         erSTBEGEhyqvv2xDdrujnVDiHj5p/r2cDmn9EyzjcYT1n0/iJjl3nmc1bwXp4ZpvtzQ6
         2Lne6d6U1NnGONNzzhXm4ohWWZWvHDC0XNVmvSz8RKnrzkeZa38P0oPoBJ664gYgmJYF
         AAUwAJt0rHVxR6tZMQ6K9yBLp7IzxNPtxO88MiGuR2AE8xM3ymQkP2B1Zvt9s+QRmhuQ
         1Zwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970835; x=1798575635;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LZWukcH3B/EDn+p+tT6JZ9wcDFXB1ZwIOBWNvUBrOnA=;
        b=cazWOKbqU+pr6bjkgizz28KRGWvIpFLKQsqD6rx4lPxaJNXSa+13M7hCV7FWXYi96P
         j8HUGXMctQqYgbKNOOuDJYWVAvFfpcmyzyF/mTWELFY8+Ug0on63dWKKurN/ZtWEOCl0
         hbsxJDrEXxXR6kDoUmC7OG9C2KJNUFUipxoU+O0e2WZLiYFBq7/WS0pim63C3H1bNWmh
         l3mACSwi4YYzvcmiWUBQ3GW3E07JADp+/JoeNKqt5WizZJcJJ/vVh/Z75p0mtlxNacl4
         Yv53E2vHrv9/T64euyDFqyr8GwKJDLWR/UHPWRcozeJqSRuT6LzMxPVYDE/13y+YvLOn
         FKwg==
X-Forwarded-Encrypted: i=1; AL+hErEMadz0LTEYC+maJISbxrg5PYxicFQ9Ua4IoCe7Z9tghOcLplH+/N24ePCPhChMHjkwzO4F3IpY6S/Jmqc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGND+5GNzzcxOyr64cW/wvywtHkjVRkyZtIjHnaNFiyR/E08eQP
	HQvdB0UaDo1b5d+urmlyrp61Z9XMIOlbykKFWkzroccbNCPEYD+5RTNQ
X-Gm-Gg: AZFdTZek0Mmjncld4C0CwikBjej9IK9zrL2oQH2+UrVZl5LTq6AGJLUfQfs329hcqxr
	Lh0GosAUNWM6TpZkUz0klBE/KK9TtSMzXaJf/xBEn6wQ3MorpwRH99QPqta4OH21Du1jH1Op+fW
	wiAACJuSwYPFaUllum+O0s29NiezU6KlK9RT3JXBb6pmTd2HN/SO/Palw/bgjmpECeKYOBHLPqq
	jave+KvfpD+NWV/VWUl7W9Iy87w8vT4tfbm8eKDYPXFUlN9+S5Jh3elGLlLXQHKS6B/rQ1Uvgu1
	kohcTf100dv+rn0wr+MCdDl9M/dbb+5QL1nkzoWHvBby87KwAmdYPMWt7ji52GstCoAvGMiIAx2
	lEz+4/3Bt3fGsOpYhcYDeKz3n5/oJVlPXfuk7+RD40aX9QV6PjlffyjSlzNkQzZunlWeOdKX3c3
	pAVgaBYl4iLSh7XVQFA4+r8oHVNLfTmyhW1GbDsZnr6fJX0NBrj/Ph36U5jKgvhDUOzxDWuCrXV
	xZcLVC3uZ1SzaMqnxVty/oh1LzlCMaQyDRkBk8v2NWXLhDjYHs6rD6QJ/nfLa0nVbY7SvePGLyx
	+0Jz2+RdXvYnn9TlFt8QjRjmFSjtr7OfM9DDfDp00nlWIANjj+9tg544eYmEpTXS7tK+6axTy9R
	S6Dd4uaK9Wu5sp8jBDpZxWwjbEBJFr3jMKnTfmpBnFSWyB18fa/+2pmgvLTDeAc0=
X-Received: by 2002:a05:690e:1444:b0:67e:bb56:2523 with SMTP id 956f58d0204a3-6820eb022famr1225671d50.31.1797970835176;
        Tue, 22 Dec 2026 12:20:35 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94d680dsm4545316d50.15.2026.12.22.12.20.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:20:34 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Tue, 22 Dec 2026 15:20:33 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:20:29 -0500
Subject: [PATCH RFC 3/5] parisc: add flush_mapping_user_aliases()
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
Message-Id: <20261222-b4-parisc-radeon-coherency-v1-3-116577b78bd9@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5411; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=9HIazcVt94e0fkSnvnIaNrCb7FbEG1GJcOW441w3YBU=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bndLL41aMbU48oCyXkTjYd8J+86LvZ4z6dZnaznb/
 Og4o4yPHRNZGMS4GCzFFFni1iuyzGrbsdTntPQvmDmsTGBDRBoYgICFgS83Ma/USMdIz1TbUM8Q
 yNAxYuDiFICpntzN8D9+9Yrvv7siEzp8FGYqf985dZ3CZNNlB96drtgblWLQmraW4X9GrORLSVd
 uK5Fyhx1sSxqXz5tvdZk75ufhnGOPu35WSPMCAA==
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

DMA on PA-RISC snoops the data cache at the page's kernel linear-map
address. A driver that maps DMA pages cached into userspace with
vmf_insert_pfn() (TTM does, for GTT buffers) gets userspace mappings at
arbitrary cache colors, and on CPUs with virtually indexed caches lines
held at those colors are not coherent with the device in either
direction.

Add flush_mapping_user_aliases(), which walks every userspace mapping
of a range of an address_space with walk_page_mapping() and flushes each
mapped page with __flush_cache_page(). Drivers cannot do this
themselves: neither walk_page_mapping() nor flush_cache_page() is
exported.

Before a device reads the pages, only those that userspace wrote need a
flush. With written_only, flush the pages with _PAGE_DIRTY set and clear
it, as ptep_clear_flush_young() clears _PAGE_ACCESSED.

The TLB miss handlers update PTEs without a lock unless
CONFIG_TLB_PTLOCK=y, so a miss on another CPU that races with clearing
_PAGE_DIRTY can leave a dirty TLB entry for a clean PTE. Writes through
it are not flushed until the next call without written_only.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 arch/parisc/include/asm/cacheflush.h |  3 ++
 arch/parisc/kernel/cache.c           | 65 ++++++++++++++++++++++++++++++++++++
 2 files changed, 68 insertions(+)

diff --git a/arch/parisc/include/asm/cacheflush.h b/arch/parisc/include/asm/cacheflush.h
index 8394718870e1..f30be90e1ca4 100644
--- a/arch/parisc/include/asm/cacheflush.h
+++ b/arch/parisc/include/asm/cacheflush.h
@@ -71,6 +71,9 @@ void copy_to_user_page(struct vm_area_struct *vma, struct page *page,
 		unsigned long user_vaddr, void *dst, void *src, int len);
 void copy_from_user_page(struct vm_area_struct *vma, struct page *page,
 		unsigned long user_vaddr, void *dst, void *src, int len);
+struct address_space;
+void flush_mapping_user_aliases(struct address_space *mapping, pgoff_t first,
+				unsigned long nr_pages, bool written_only);
 void flush_cache_page(struct vm_area_struct *vma, unsigned long vmaddr,
 		unsigned long pfn);
 void flush_cache_range(struct vm_area_struct *vma,
diff --git a/arch/parisc/kernel/cache.c b/arch/parisc/kernel/cache.c
index 98200b6b5b82..cacfc47e0663 100644
--- a/arch/parisc/kernel/cache.c
+++ b/arch/parisc/kernel/cache.c
@@ -17,6 +17,7 @@
 #include <linux/module.h>
 #include <linux/seq_file.h>
 #include <linux/pagemap.h>
+#include <linux/pagewalk.h>
 #include <linux/sched.h>
 #include <linux/sched/mm.h>
 #include <linux/syscalls.h>
@@ -773,6 +774,70 @@ void flush_cache_page(struct vm_area_struct *vma, unsigned long vmaddr, unsigned
 	__flush_cache_page(vma, vmaddr, PFN_PHYS(pfn));
 }
 
+static int flush_user_alias_pte(pte_t *ptep, unsigned long addr,
+				unsigned long next, struct mm_walk *walk)
+{
+	bool *written_only = walk->private;
+	pte_t pte = ptep_get(ptep);
+
+	if (!pte_present(pte) || (*written_only && !pte_dirty(pte)))
+		return 0;
+
+	/*
+	 * __flush_cache_page() purges the TLB entry, so the next write traps.
+	 * The TLB miss handlers take no lock unless CONFIG_TLB_PTLOCK=y, so a
+	 * miss on another CPU that read the PTE before set_pte() can still
+	 * insert a dirty TLB entry after the purge.
+	 */
+	if (*written_only)
+		set_pte(ptep, pte_mkclean(pte));
+	__flush_cache_page(walk->vma, addr, PFN_PHYS(pte_pfn(pte)));
+	return 0;
+}
+
+/* Without this, the walk skips VM_PFNMAP, which vmf_insert_pfn() needs. */
+static int flush_user_alias_test_walk(unsigned long start, unsigned long end,
+				      struct mm_walk *walk)
+{
+	return 0;
+}
+
+static const struct mm_walk_ops flush_user_alias_ops = {
+	.pte_entry	= flush_user_alias_pte,
+	.test_walk	= flush_user_alias_test_walk,
+};
+
+/**
+ * flush_mapping_user_aliases - flush userspace mappings of device pages
+ * @mapping: address space that userspace mmap()s the pages through
+ * @first: page offset of the first page in @mapping
+ * @nr_pages: number of pages
+ * @written_only: flush only pages that userspace wrote since the last call
+ *
+ * For drivers that map DMA memory cached into userspace with
+ * vmf_insert_pfn() and friends. DMA snoops the cache at the kernel
+ * linear-map address, so lines that userspace has at another cache
+ * color are not coherent with the device. Write back and invalidate
+ * them along every userspace mapping of the pages in @mapping.
+ *
+ * Before a device reads the pages, only lines that userspace wrote need
+ * to be written back, and only pages with _PAGE_DIRTY can hold those: the
+ * dirty-bit trap sets it on the first write through a TLB entry. With
+ * @written_only, flush only those pages and clear _PAGE_DIRTY, so the
+ * next call flushes only pages written in between. Before a device
+ * writes the pages, userspace may hold clean lines that would go stale,
+ * so flush every page that is mapped.
+ */
+void flush_mapping_user_aliases(struct address_space *mapping, pgoff_t first,
+				unsigned long nr_pages, bool written_only)
+{
+	i_mmap_lock_read(mapping);
+	walk_page_mapping(mapping, first, nr_pages, &flush_user_alias_ops,
+			  &written_only);
+	i_mmap_unlock_read(mapping);
+}
+EXPORT_SYMBOL_GPL(flush_mapping_user_aliases);
+
 void flush_anon_page(struct vm_area_struct *vma, struct page *page, unsigned long vmaddr)
 {
 	if (!PageAnon(page))

-- 
2.56.1

