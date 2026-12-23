Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798023384;
	b=WIz/BQ049yixa5hE68BJogtBZZqzOdskCZ23gWHb+YNpg//vTy78D8nfkGmyz+2unJc3
	 +3RSP0BZLx0GGABkHiML9GgVUcVT7stIUTqKqjVS+h3u+uDYRhXgyCzpqvBFxslR19uSr
	 LevCH3Q5Iun/XH3Bm3+NRvsN/NLnyh7gcZ5NvcjSSKNf/MKwYFhHpTztaAVCWHIYQ82sb
	 YBqdWaBIUB0f4SG+BETa099PNUBK6LCg75mrtZuHKBAMWGRPahvBnf1IdCyyAryhIdgay
	 vc3IbEqFI9e0W97WC4lkjfuqLJ/c8y+Bl4bGSCpzbVmqLl8FRsRdF9+tGAksiEJTkiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023384;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DBSbZR/akoT2lVS0oocuK7dsIDO6Rqoa6epI445x5Xk=;
	b=aZFuuXoSr3w3Hsk5jAgR+Cjayx1hD6MXtl6uOlDdhdCwaGsL+BH1lY5qGiZgUfCRTXkw
	 fYS9IdIgf5LB/GfZuBC+ZqJ6V1oDSRPwC/cKqpG2k5i1zbzm9F+i7ZB/EuyCR6xaQ6VJu
	 qxSfLxnB8I9WyX1CD1zo/+nbngvybf4fijNMv1WmZffoLSonJ3Q3CvxcC++JOZ1F/zOAi
	 vbo0n0yENqn+LSM0GiaREew1rQT+lsxdcyGHxDY9zuJii1WIhmPJW0bGL/oQPJQwKNb7V
	 B1eXlTei05C/EyLiwyelrs/gwklhND7oq1vdCcd201zETN/g/f2Pxy0Gt+aHkYH2GsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YFSauCzv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47AE5606A333
	for <linux-parisc@vger.kernel.org>; Wed, 23 Dec 2026 10:56:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47AE5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YFSauCzv
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6ceed510723so1938177a12.0
        for <linux-parisc@vger.kernel.org>; Wed, 23 Dec 2026 02:56:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798023382; cv=none;
        d=google.com; s=arc-20260327;
        b=ix/VPNS5dBJ6aEW30rbG343m93AUziYPvEkIoklIJl9jb5oJrraKWaG7QF8pPan58o
         wSsyr6DkkCD0BXzI9DqAt+vDlLba+az3luHaMZZ79D7tzJRZI2b9uYL+NDZAOVDTqnOz
         lTPHH/FnNzWxUVs1VQ1woHm21FdQE1oT+Vsc8RYfLVl2adtRHrFXwmrcWfR2lJMx8XVF
         N9hzj0OjmGGDfA/l+j3T4ld7t45zfExZasIacMUd+lMNFqtheMLSmuFlvPgiv5IAYBXn
         YlfvELoVresMHhUBOMyl6ck5oaD0boUbNB3yJp7OjxiidKpipsQCLMEiRf15Wenl4cjc
         9Npg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DBSbZR/akoT2lVS0oocuK7dsIDO6Rqoa6epI445x5Xk=;
        fh=YahoPRNXLzyi7ICOwIptLIvmjrs16Dh7/kiW6bXDqtg=;
        b=n+8aa7I5Stl08ht531bXrK27bu53UUCG9cwiWudMqVrW+J9dOzk6ghl7LavhGo2vkZ
         Hpe+6GZoZ1Wn0SYlaPVFc8dfOAjdm/ru+UeOK7XZaTsCjXs3muEbkQHSfxWVsZDAsuGU
         rEveVgebzqROa34WpAeJLVF7aKox/vuRG5+hzAAfrysk6njvzRWZ8yBPCUxvPttNPv14
         xDZXrnhXeAoWVMaUo2B3s302uOsmjJkGxOmgr9T316TIsC1JJTRdTNJ+twXsNAcRBvs4
         Y6H9duOVOpF56qWjGbWHReeiBdZ4/Gv2U/0oXqIdqW7ol+WdhAouvVbhR13ZiHd07tkK
         vE0g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798023382; x=1798628182; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DBSbZR/akoT2lVS0oocuK7dsIDO6Rqoa6epI445x5Xk=;
        b=YFSauCzvIz+1OrJor3YLbcMOVajzYLlJRU7FSSBBQ3E1PC7O6zTAKDLt7WBGIAhtX9
         h9PHJYwbET85albNmWDdbZo/ui0ntcHzwN30/M3Zyfp2ENas+O9wRPZTZZfZEF6aHYrb
         XDGrOuk2HFjGB1Ud5yADqgBxQsHcAjWwrTqxemjSkkjcxlGdCpLcYaOO0HxFtDm5aM1n
         4chfu/9BC02a6ngGn5tVYzYUpnSUgRYa0BLLLS1ocebEWvpBYbsacLHxdihOnJowASnj
         YQwA5UYv6q+PQAxyEHdhWGLK4/+rjx+sjuZAjfNDm7rWQMDCsHPCcI0F/v2x78/8y0JW
         nLHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798023382; x=1798628182;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DBSbZR/akoT2lVS0oocuK7dsIDO6Rqoa6epI445x5Xk=;
        b=MhxKkK3c5i+WPy0cOSEC78e0HCg3jXGQqubJSUCrvh/C48+hD1LBhxewj2Yyb0dJwh
         ko1frTG1RL0PD7r34RHCqJX4wUEXW9CgJiOfzlFev09XZG2wmzxr1ASIhS4r5FXDwNjk
         i109M2Hn6Of2CVZ3T0BSiGfkERyQ4ibkJkIoi/69+wNp+0OOnIHWNiNUyqguNs1tCYSR
         jJSIxXI8H37XPUoGvJm7/JX740eyS4P2Z2CF+9++RRCjvmCK8Wwk5OStWTThbF2my+5F
         tnBp7YHGGkDPFAFIMf1TC36mDgS5i89HVX5FpjeizIfQbPVjwwoXH2aYE9Gvg2CCCc9l
         duRw==
X-Forwarded-Encrypted: i=1; AL+hErE+pgCzVbIyLxbjN0XIwzttqCUcHW9BLYpRF/0fITAItFPydJzAtFWhQPnheTQ6DBkZ097pF0YQpLm+aB4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHl5zTzMMDfKBZ9fbTDWouPa3FjzlgnORQBSvinqwEIpHxt8SVf
	MuHsK9eD0R4DwyiBhOHW3fS9UOSEKIqbcLs83sfGm+P/CEfQcLzj4F3g7VJYuZ+VXnS4AAOp6kp
	xhIEkJ4znW5t/EgOVv/3xY4aM5Oe/Mk4=
X-Gm-Gg: AZFdTZehzBRPoYalqd+Qdnx+Njr2ENdIg9DoKh4l+WMLL0tnCSU2SeGiDQN9EweBMht
	mGmJKbenXYgNjckVJ4ei/ulIPJXDg0SiVPr1AkIR7QnfTzhmHwwzJIOxAxZbPq9majkDOARfKbY
	xwyU/TZJUFQ+DOJXqj9jH0LECH7jGmC4mWGZ2/OhqCAnR7HbRVw+IfHr/1CxbjMkhLeZGKbdswq
	VYBoGuWmStfvEjobCcpz0uHJeawGRXV7CAUuOCTXBCZKMA80vcNimb/2cJBeCiop4by52r5NAXC
	EnS9N2Y8ybh/Dn7J+Cw0M+OW9ssgbKKCpi7VrMI9COui2+/5nwYX9ixSDTbm/dwtVKzVi8+NIWp
	BLfm5waLy2SMQt8It1b7ZFexrzEG7Sd1Ds/tWLo9kKUqv9ujkrKXldvzi/SwuV2FhcKz1R2Z0af
	KTq8wFqcuXkPKL9zavSGm9Vng6WqWXPLvpe13IAto7tmAf
X-Received: by 2002:a17:907:d649:b0:c56:883b:26 with SMTP id
 a640c23a62f3a-c59ea5fda60mr321283366b.7.1798023381223; Wed, 23 Dec 2026
 02:56:21 -0800 (PST)
X-Mailing-List: linux-parisc@vger.kernel.org
List-Id: <linux-parisc.vger.kernel.org>
List-Post: <mailto:linux-parisc@vger.kernel.org>
List-Help: <mailto:linux-parisc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-parisc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-parisc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-parisc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-b4-parisc-radeon-coherency-v1-0-116577b78bd9@gmail.com>
In-Reply-To: <20261222-b4-parisc-radeon-coherency-v1-0-116577b78bd9@gmail.com>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Wed, 23 Dec 2026 11:56:09 +0100
X-Gm-Features: Aa3M54rIKH41qWzrPappmKo6eXdP2k1YRMQQ19jwVLMiSRdEy-R6VEFbq9kN5Os
Message-ID: <CA+=Fv5RZzZFmyg8pEzWD+8GDEZSS9p5bCQAuOaBg73AYuAnfhQ@mail.gmail.com>
Subject: Re: [PATCH RFC 0/5] parisc, drm/radeon: make GTT buffers coherent on PA-RISC
To: Matt Turner <mattst88@gmail.com>
Cc: Alex Deucher <alexander.deucher@amd.com>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>, 
	amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-parisc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Matt,

Seeing these patches for HPPA inspired me to dig out my HP C8000 from
storage, after some cabling and moving stuff around in the basement it's
running again. Anyway after getting things in order, I had to take it for a=
 spin
so I tested your patch series, below is some feedback.

On Tue, Dec 22, 2026 at 9:21=E2=80=AFPM Matt Turner <mattst88@gmail.com> wr=
ote:
>
> With these patches, a Radeon HD 4650 AGP (RV730) works in my HP C8000
> with Mesa's r600 driver. Without them, radeon fails its ring test.
>
> On PA-RISC, DMA snoops the data cache at the address a page has in the
> kernel's linear map. The caches on PA8800 and PA8900 are virtually
> indexed, so if the CPU accesses the page through a vmap or a userspace
> mapping, its data can be in cache lines that the GPU doesn't snoop. TTM
> and radeon use both kinds of mapping for GTT buffers.
>
> Patch 1 turns off write-combined GTT, because the GPU hangs on the first
> draw with it. Patch 2 makes the kernel write the ring and IBs through
> the linear map. Patches 3 and 4 flush the userspace mappings of every
> GTT BO in a command stream. For BOs the GPU only reads, patch 5 flushes
> only the pages userspace has written.
>
> I'm posting this as an RFC because I'm not sure about the approach:
>
> - Should this be in TTM or the DMA layer instead of radeon?
>   ttm_bo_kmap() could return the linear map address for contiguous
>   cached pages, and the flush could be an arch hook instead of an
>   #ifdef CONFIG_PARISC.
>
> - The flush happens only when a command stream is submitted. If
>   userspace reads a BO while the GPU is still writing to it, the cache
>   lines it loads go stale. Do we also need to flush before the CPU reads
>   the results, for example after the GEM wait ioctl?
>
> - Would it be better to map GTT BOs uncached into userspace on parisc?
>   I haven't tried it, so I don't know what it costs.
>

I reproduced the ring failure on my C8000 with a FireGL T2 (RV350 GL,
1002:4154, 128 MiB). With all five patches, the ring and IB tests
passed (1 and 0 usecs respectively). Without them, scratch 0x15E4
stayed at 0xCAFEDEAD. RADEON_INFO_ACCEL_WORKING2 went from 0 to 1.

I booted Helge's for-next at 99c5e75c77b8 (7.4-rc6) both ways, with
all seven IOMMU patches and no separate Radeon fixes. Both runs used
four PA8800 CPUs online, 64-bit SMP, R300_cp.bin and PCI GART
(agpmode=3D-1, gartsize=3D64). This path already clears WC, which points
to 2/5, though I didn't bisect.

My 32-bit test passed 320 NOP IB submissions (64 solo, 256 across
four concurrent clients). Each client wrote to a mapped 64 KiB GTT
BO from the CPU and used both read-only and write-domain relocations.
All GEM_WAIT_IDLE calls and CPU readbacks passed. The GPU never touched
the payload, so GPU-to-CPU visibility remains open. I didn't run Mesa
or Piglit.

> - Patch 3 clears _PAGE_DIRTY under the PTE lock, but the TLB miss
>   handlers don't take that lock unless CONFIG_TLB_PTLOCK=3Dy. A miss on

Would enabling it be enough? I had TLB_PTLOCK off and split PTE locks
on (PA20, NR_CPUS=3D32). With TLB_PTLOCK=3Dy, entry.S would take
mm->page_table_lock via CR28, while pte_offset_map_lock() takes the
per-table lock. I'd keep 4/5's full flush on SMP until TLB fills and the
dirty-bit clearings are serialized.

On 2/5, should we flush the vmap alias or fail the mapping if a
fragmented ring or IB pool forces a fallback to ttm_bo_kmap()?

Does your VRAM fix cover r300_mc_init()? VRAM is at 0xffffffffc0000000
and GTT at 0xffffffffbc000000. In r100_copy_blit(), offset >> 10
appears to spill into the pitch field (0xfff00000 vs 0x10300000 for
a 4 KiB stride at the VRAM base). I left the move test off for that
reason. The baseline skipped it when acceleration failed.

>   another CPU can leave a dirty TLB entry for a clean PTE, and we then
>   miss a flush. Is that acceptable, or should this depend on
>   CONFIG_TLB_PTLOCK? On the C8000 that option made no measurable
>   difference with one thread, but TLB misses took 6 to 7 times as long
>   with four threads in one process.
>
> Userptr BOs and BOs mapped through a dma-buf are not flushed. Mesa's
> r600 driver doesn't expose userptr on big-endian.
>
> The series applies on its own, but a C8000 also needs "parisc: iommu:
> fixes for large mappings and IOVA exhaustion", "drm/radeon: bug fixes
> found on an HP C8000" and big-endian fixes for Mesa's r600 driver. With
> those, my GPU reset series and a patch that clears new VRAM buffers, a
> full piglit run had 11652 passes, 6 warnings and no failures. The
> warnings are all from ext_framebuffer_multisample_blit_scaled. With only
> patches 1 and 2 of this series, texwrap and fbo-generatemipmap-formats
> fail.
>
> I used Claude to write these patches.
>Also there as been some work on the use of Use strscpy() instead of the de=
precated strcpy().
> Signed-off-by: Matt Turner <mattst88@gmail.com>
> ---
> Matt Turner (5):
>       drm: disable write-combined GTT memory on parisc
>       drm/radeon: make ring and IB writes visible to the GPU on parisc
>       parisc: add flush_mapping_user_aliases()
>       drm/radeon: flush userspace aliases of GTT BOs in each command stre=
am
>       drm/radeon: flush only written pages of GPU-read GTT BOs
>
>  arch/parisc/include/asm/cacheflush.h   |  3 ++
>  arch/parisc/kernel/cache.c             | 65 ++++++++++++++++++++++++++++=
+
>  drivers/gpu/drm/radeon/radeon_cs.c     |  4 ++
>  drivers/gpu/drm/radeon/radeon_object.c | 75 ++++++++++++++++++++++++++++=
++++--
>  drivers/gpu/drm/radeon/radeon_object.h |  6 +++
>  include/drm/drm_cache.h                |  8 ++++
>  6 files changed, 157 insertions(+), 4 deletions(-)
> ---
> base-commit: 1fe77ae4352dad3841cca7eba06b14d7e08d4147
> change-id: 20261220-b4-parisc-radeon-coherency-4062026e5714
>
> Best regards,
> --
> Matt Turner <mattst88@gmail.com>
>
>

Magnus Lindholm
