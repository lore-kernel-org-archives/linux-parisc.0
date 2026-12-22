Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970832;
	b=ikxIBFpMyjMi98zBUEJ/KCwAo1ijtVC3+XW03fuHpZ5UPsppcy/A+Z02nr/VpDAJXYIB
	 FTMwylEo22oWhN3+9LyiRflCkL92UPn/aJ7vWtLjaRnh4JSKMSCa+LgFRqa6IsiVb9ey3
	 getajb3YhgnhzIzYBdvr+R2xukUMC1welv3i7cDBmMI18B7opLTXJNPeMuikIxcBQ9UEi
	 9uqHjXc21CQgsAxw6YzJ1YvCyqf3JbeYns5OSQsEDif9cZM8QP+SGhZddaC20JUqAvYDh
	 sIa4WrSLdQu/yNXHxtKPowhguRm+24lvVVeXNLx4PVrJTzytaKSBHOkQcGGQ99UPouw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=QLlLgUeT4IKII4MWL9PCe6kQK8T5N/PKScALqDkozxk=;
	b=T66Djv5G80i1HyRJTVdXdH9Wv+fLgctmyKUjKo+oJ9Mhl0kLFvE0alC/PRLgAnsn5SEA
	 qq26H9X26vDG5Q3QNTWOZ8UU94KaQjAJBF6zJVe4a9MIJw4OUA+IoyZorbrurYg0zqSKe
	 8p53dFNR8/aC3+yFoSgEX/btsqGDjPO+uBKKyXBbLxJ+qXqPpwRpbR5iyttY8NS15KYFV
	 ULDsyMVzeF0x5152D18744oN9+Cy/77BIPPH4RNKCJaYhc2EUPNrV5qfYlMPBS15xqYX6
	 8gZzvV625DF9tNJgYlpC5YY5gHxyKDN5m+e1GF+mAGC3RYUf+nHjlvXZdvDCpfphF8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zfqwfVy9;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FDBB606A681
	for <linux-parisc@vger.kernel.org>; Tue, 22 Dec 2026 20:20:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FDBB606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zfqwfVy9
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b8e3244f6cso12049737b3.1
        for <linux-parisc@vger.kernel.org>; Tue, 22 Dec 2026 12:20:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970831; x=1798575631; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QLlLgUeT4IKII4MWL9PCe6kQK8T5N/PKScALqDkozxk=;
        b=zfqwfVy9wCuosUTAsvdAZq3qe/dXxkgqf8+odm53LoHjNmhWuEPG7REorLFNooI899
         Zux2ERdweqAqUOgZ/ZdNHVy+fMk8tw0M0szVQg0b50UaviNs7o5W7h4jx71/G24/tEIN
         BtOPez6440XVQHY9xfHhNMjJWZMMYQDXdAji2tb7Ii3WV3nxUj3FdzLI7M+GdVSM+7fk
         HuUbv4b2ThvQXt0kHlc3TIXEO24XxkXGRlW9Ak6jVMutROThklKUCl5CWuwHebSmRCzr
         KFMNekKV7fjoC1TzmjNydjT8QfAt0U1gtRAxgXov3bmpY4pDBR0334FT/iF7jSCSoowk
         HabA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970831; x=1798575631;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QLlLgUeT4IKII4MWL9PCe6kQK8T5N/PKScALqDkozxk=;
        b=wwrJW+bBFN6ZDOG3MC1z/u/0Vix3EVV7RCEdIM7Tzg4p+TyvdV3ZCl//D9LU6ID0/T
         UlyfTxb+irXF+aH0JrBskwt8x8fxSmyh0q5B2GRY+7MldHioDDoJtTVINyDrZpVrOBn5
         sWYJvIYVcOI4mMvqwK+du4wEXqPV95Xu5wTaBp+fmwnbIqhNgsnP2QGNqWcUOyaTzA5i
         sHZhpAfUENU5EvnyWSLKyk5VDIy3IDQtRskEYqE9vO1Iy8u+A6p2OuAK2p3aUj9AmQx7
         zxthKKnCv8nQ7G+DmUSTHCsR/9PwJKt7ZoWJWI3zbe/q8h1jfh2T1TLOvHAwP5mUtcL7
         UCRw==
X-Forwarded-Encrypted: i=1; AL+hErFuynE4XWqhvnjz2wkaiUDsBHsjbFD+ewV8HHC8RuSkhbM1TTKc4hWMbyKUEFAoZEfyAYmFpfxWWse6DAw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhJKYMp6lTqgi/dRZtGE4H4zHz+x85dq8qAAnzBYFM6dRzYNQL
	HFqQxAv9AzrPKtB+0KSMvB5ppidun7qnet9Nd8oAjIsbRzK0hIQb4rDK
X-Gm-Gg: AZFdTZcG6NqK5VnAAIOgExDBsiKxLPYIZDudXcuTKnjnbm+cldDk+NwEv3LanV5LrfR
	Hz8nJCKfulN/RzSFJK6AD/ehcDNKdF3KXr/mgjSVW+5mcC+kMZ5Tyr65JBSRfXt6XPaTYgH9YrT
	QPxmaXtMrIKdarQZLf0FBaC1ce4gAEQEy3iQcF3ZJ78UFAGSH9rQcZG8f8Rl54gcew4UeYPCqlm
	t0plQzdPqIJwYC+0Wa/wQRc1g+vseCUu0oi38JoQNluwvM7tI7NFww+Uhs9wWvSRIE4FaIKZpFV
	5kRnGG0hymDj4uGYdcYRashwVdt93hd27BWzQl70Z5craO5/o/7O318DLGqFwYWizK1AldGvkEm
	4SmywKLTmE9Z4J0CkQkLMfw2E7mUv1JT/BuJph8WXTG6jJyD6uPxcXjgFDeZQw9mWcYox52RWxw
	JNpKEppllJikgFvNiQ/Pdvym55i0h0V+BzfdnRmVXIKoHpuNoJyIz2wc1s6BH2n4lKie2kwLmnr
	0NlIh9Fa2VdbaQXf/jfM+oBximjcWaSnvB7K8qU5K1sYIszyjQVJVCxcsPyJYIoRtmKo+fTVhNL
	71PClKP3ajncDM7Pxj72ZKSufxXB3QEc1gf1Lm0ZQoZs6yxylApUll4TZLVeHXd1/IBurlwRKwW
	exC6V7vN7nvuV/mIAhBQpRsE/ZqtH/Cv+V8qgQAWKljeFBD7hs7pYNsG8GP3kt+Y=
X-Received: by 2002:a05:690c:698a:b0:8b4:fd7b:be17 with SMTP id 00721157ae682-8b9269422e3mr2287257b3.27.1797970831546;
        Tue, 22 Dec 2026 12:20:31 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8ffb5841bsm32975587b3.17.2026.12.22.12.20.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:20:30 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Tue, 22 Dec 2026 15:20:29 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:20:27 -0500
Subject: [PATCH RFC 1/5] drm: disable write-combined GTT memory on parisc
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
Message-Id: <20261222-b4-parisc-radeon-coherency-v1-1-116577b78bd9@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1834; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=h7h0FrpvFOXsPlu3LR/bnovLrWSiabgN7k8Wx6t1DGQ=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bnfVPWU96XXynqturKnpZROXrhe2txQr6ma2GMw7b
 bt9doJBx0QWBjEuBksxRZa49Yoss9p2LPU5Lf0LZg4rE8gQaZEGBiBgYeDLTcwrNdIx0jPVNtQz
 BDJ0jBi4OAVgqo+WMPwVO322ziqL/aOKsk2+i7v0SvVfE1ku7dr69VP+on8T/5mnMfzhku98n/e
 14Z6n5PJ3s0udqo+tPZaq8KLYyijvatBR4wo2AA==
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

On an HP C8000 with an RV730 (Radeon HD 4650 AGP), the first draw from
Mesa hangs the GPU: GRBM_STATUS shows VGT, PA, SPI and SH busy, and
SRBM_STATUS shows the memory controller busy forever. A soft reset
then fails with "Wait for MC idle timedout" and the ring test fails.

radeon uses its own PCIE GART on this card (agpmode=-1), not the AGP
GART. Mesa allocates its upload buffers with RADEON_GEM_GTT_WC, so
radeon maps them through unsnooped GART entries. The kernel's own GTT
buffers (ring, IBs, writeback) are cached and snooped, which is why the
ring, IB and copy tests pass. With all of Mesa's buffers in VRAM, or
with R600_DEBUG=nowc, the same piglit test passes, so the GPU's reads
through unsnooped GART entries appear to be what never completes.

PA-RISC has no write-combining anyway: pgprot_writecombine() falls
back to pgprot_noncached(). Return false from drm_arch_can_wc_memory()
so radeon and amdgpu keep GTT memory cached and snooped.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 include/drm/drm_cache.h | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/include/drm/drm_cache.h b/include/drm/drm_cache.h
index 08e0e3ffad13..e38d5c735a89 100644
--- a/include/drm/drm_cache.h
+++ b/include/drm/drm_cache.h
@@ -67,6 +67,14 @@ static inline bool drm_arch_can_wc_memory(void)
 	 * optimization entirely for ARM and arm64.
 	 */
 	return false;
+#elif defined(CONFIG_PARISC)
+	/*
+	 * PA-RISC has no write-combining: pgprot_writecombine() is
+	 * pgprot_noncached(). On at least the HP C8000, GPU reads through
+	 * unsnooped GART entries appear never to complete, so keep GTT
+	 * memory cached and snooped.
+	 */
+	return false;
 #elif defined(CONFIG_LOONGARCH)
 	/*
 	 * LoongArch maintains cache coherency in hardware, but its WUC attribute

-- 
2.56.1

