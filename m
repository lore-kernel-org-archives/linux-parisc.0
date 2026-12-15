Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.71.212.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355977;
	b=GnimuIfO7goXkl+nd/hYQcUMQQPW5bjFSot2bS386qKRIbsdyhmwAl5CF52t52YQF+eb
	 Pz78A7yNMfm4GxmQQRjiNZc55M0fCG9yGdD8XWSROjc2QfoQhRvl1eVjFk26WZe5v6CXw
	 kXafq6CFcrGB6OdrjipyIaoD/hDenYX9k+LFzpZfCsxKljJU0FEoQ/JMfAYab5GO3DTBQ
	 9Rww0PkibiH6kFblcnirbOCnKuYfK1qL6xfyTD/EMh7LMR3rtHVs4lcTj9LOMg4HUbUVM
	 KEaonfin9F4WelRcJ7teGj3GzYmmsiQfJNCdcPd1appdH5oOzQ+IcKOvAo/cDFN4Pjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355977;
	h=DMARC-Filter:DKIM-Signature:X-RG-SOPHOS:X-RG-VADE-SC:X-RG-VADE:
	 X-Originating-IP:X-RG-Env-Sender:X-RG-Rigid:X-RazorGate-Vade:
	 X-RazorGate-Vade-Verdict:X-RazorGate-Vade-Classification:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=VjxFBjBJZ276Nb7Bm0Vnx4mc029+R/ZB6aLqORXv5C8=;
	b=JOYOWyTcC5AVQ3gkd/2+0hM6U/aMVdt/k8ZJP9UZ7CZscwfWMeEVpWgvDbroIklsJKCJ
	 njdo2PPNvDC+X/ET9GLYU/q1IfSHYihcRym3+/fm2+SnVo2ZP2UtVYPgobJT7+9Dgs8Qu
	 zbnYZJbvJMD6jxNbFu0vgpwMMJXH534ZDBVHgA3ktZcHYOGprXhZ+vb4SNc9cn2rf2A5m
	 g9B/a5cCci+XYw3XNV9AhyYGfj4F3R9zDjrGSRkYt0EVji6I7iUichSOY68WNfsHCMOJJ
	 Odj2GggQ453SyW3qYsqgOwFPHqH8xHSxzsFmGKQaz/mzWbUjQ718pWZfyzHvUOcCKBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bell.net;
	spf=pass smtp.mailfrom=bell.net;
	dkim=pass header.d=bell.net header.i=@bell.net header.a=rsa-sha256 header.s=selector1 header.b="viCL/BI5";
	arc=none smtp.remote-ip=209.71.212.37
Received: from cmx-torrgo002.bell.net (mta-tor-005.bell.net [209.71.212.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB62A606A31D
	for <linux-parisc@vger.kernel.org>; Tue, 15 Dec 2026 17:32:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB62A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bell.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bell.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bell.net header.i=@bell.net header.a=rsa-sha256 header.s=selector1 header.b=viCL/BI5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bell.net; s=selector1; t=1797355976; 
        bh=VjxFBjBJZ276Nb7Bm0Vnx4mc029+R/ZB6aLqORXv5C8=;
        h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
        b=viCL/BI5E43Qnm4peSfJtYKgfu7PNCzTCNYgR03BxemyqK5IqV51Yge0rD9Iy+KG6MctO/8jiJl3AS1pO9DgcNc8sNWDPmRM4X/SwhjaUZzUB3DOPRO8gTqZT5Pc6IbacnjI/qkBWu3oCxlDgQ5zJV0PlhGUv664hHjtc8FYV/k+PVPUL2VAUMM78k/vjTCn31+FRs4ag7ZZLTP4soz51CfItYyDVuc4CwglbJD4cyUHXEvXP9L0Jb4oCY5cy741nXquqB1nZkWVkgQ/jcnn4Dm6jmNKOwffmULJzZTCyav2vZqypbTymg3QNv+ScoTHTlw3Z/BbmQ/s3/Zf6Kd5AA==
X-RG-SOPHOS: Clean
X-RG-VADE-SC: 0
X-RG-VADE: Clean
X-RG-Env-Sender: dave.anglin@bell.net
X-RG-Rigid: 6B1854BB00FDA313
X-RazorGate-Vade: dmFkZTFqNsvvIQmewKmF+2Uz123TPjesdfPwvHEcfYnUoPJKy7HymVzP/v/hoCGDV8K8PGV9FEUGrlwGVzcR6FtUoYQNrCa+xuX9Y9A4c3WS9mUZWpib6GmausO5QRC7klRuyvi8BEZU8dZGhX693XIGPl/7U96cQsQ5mRfhVlxKMOELJwphKi5hlEiLerR9KvaN9qoAdcLKK9Fx+EWaeJMJoYvgV3oHgtbMIexZyzhv3qh3bjbJnR2Jy5XKOGgH1NKWUXWcla08kCDl4GeThBBj5hDthbMWu1ICKm5xY6iwkYpHOrzFMWnyH2kirirvVTT+bwrdeB/DVxeDspZPJS4BzbpyDj6oYnjSAJyDzUBX2cm5QlyWqEzq1K+I9UjhRyHDG2a+VNxo5ci8VUQZrj/9GpNjeWXhoXWSvGLQH/0OiUo9cpG2MeGBdSqdsippOf3JuiLk/WeHfGOmnKX7nsOM51ErK+Gn0PXaKYTOw0mLJBeh9i9HGqfEDHaAXkKIJmFuifkfVUnYnZQ1PJwrfXby3/X8q8XiA76vEUHIkfJQpBkgIrlOmdL3NG//TdV67/nFauBULFnX8jKVCgUNBkE6srCDKqXUhL9hNKOrygBY4hew39RFcoCXvSiWbrqtHWYEBaMlUE6dYrwbA4zZ9GRKbBuPpcNdre/xlZUUJ8YCrIBfNA
X-RazorGate-Vade-Verdict: clean 0
X-RazorGate-Vade-Classification: clean
Received: from mx3210.local (142.126.193.26) by cmx-torrgo002.bell.net (authenticated as dave.anglin@bell.net)
        id 6B1854BB00FDA313; Tue, 15 Dec 2026 12:32:46 -0500
Date: Tue, 15 Dec 2026 12:32:44 -0500
From: John David Anglin <dave.anglin@bell.net>
To: Helge Deller <deller@gmx.de>,
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>
Cc: linux-parisc@vger.kernel.org
Subject: [PATCH] fs/exec: Fix off-by-one page stack expansion on
 CONFIG_STACK_GROWSUP
Message-ID: <ayF5tMcrHWFg0PFA@mx3210.local>
X-Mailing-List: linux-parisc@vger.kernel.org
List-Id: <linux-parisc.vger.kernel.org>
List-Post: <mailto:linux-parisc@vger.kernel.org>
List-Help: <mailto:linux-parisc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-parisc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-parisc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-parisc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="Fa9aGlG9JFzA7spW"
Content-Disposition: inline

--Fa9aGlG9JFzA7spW
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

When executing a binary with a tight RLIMIT_STACK on architectures where
the stack grows upward (such as parisc), setup_arg_pages() overshoots
the stack limit by one page and kills the process with SIGSEGV.
For example, on parisc (4 KiB pages), where setup_arg_pages() attempts
to expand the stack by 128 KiB (131072 bytes):
(ulimit -s 132; /usr/bin/true); echo ?
Segmentation fault
139
(ulimit -s 136; /usr/bin/true); echo ?
0
Unlike expand_downwards(), which rounds the target address down to a
page boundary, expand_upwards() expects an address inside the faulting
page and rounds up to the next page boundary (address + PAGE_SIZE).
Passing vma->vm_start + rlim_stack causes expand_upwards() to expand
vm_end one page past rlim_stack (e.g., 139264 bytes for a 135168-byte
limit), causing acct_stack_growth() to fail with -ENOMEM and
setup_arg_pages() to fail with -EFAULT after begin_new_exec().
Pass vma->vm_start + stack_expand - PAGE_SIZE when expanding upward so
expand_upwards() aligns vm_end to the exact stack_expand boundary, and
fall back to vma->vm_end - 1 when stack_expand <=3D stack_size.

Reported-by: Adhemerval Zanella Netto adhemerval.zanella@linaro.org
Signed-off-by: John David Anglin danglin@gcc.gnu.org

diff --git a/fs/exec.c b/fs/exec.c
index 3f301138e65a..7b9c2c0c2485 100644
--- a/fs/exec.c
+++ b/fs/exec.c
@@ -707,7 +707,10 @@ int setup_arg_pages(struct linux_binprm *bprm,
 	stack_expand =3D min(rlim_stack, stack_size + stack_expand);
=20
 #ifdef CONFIG_STACK_GROWSUP
-	stack_base =3D vma->vm_start + stack_expand;
+	if (stack_expand > stack_size)
+		stack_base =3D vma->vm_start + stack_expand - PAGE_SIZE;
+	else
+		stack_base =3D vma->vm_end - 1;
 #else
 	stack_base =3D vma->vm_end - stack_expand;
 #endif

--Fa9aGlG9JFzA7spW
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEnRzl+6e9+DTrEhyEXb/Nrl8ZTfEFAmshebQACgkQXb/Nrl8Z
TfFuzg/+I7tFTXqn9BvmEmG3NrRNfT2b2DVhTOqYPI97JuQv+adpegwh0QYByuWi
Quz/vF+/Ss4zhopyCJ57RrutUoeqbfVW0M2/iYpeVa9rtxKal10wpfIkywuJweYx
noGDTVbw6yMN/4GlOCSaDXWk6b2rBmJMkqMm6b9tRes/bxTser7ZRxkZUYzPxYfd
/gTtyLT4X4IaKHmqf128TNl3rARukGIUwuAZo7PvbDy3PiurXMN3NHG+YlpTdfo0
Qqbpx3gAb/wiOArm4sQyEeA+mD2oQYHzyowscsXVAEp1WvbgZgAcE75IK3oG69gh
YXu3ZB7y7qQKvL0KKD8dqKjwvOR2dxAId4lMHDZRIZCLrs+Tp+YphmIxh5lqsWNd
nzmfyMWbz/XikEyRQ2Qje3KvaGorAn82AxiKdw7siaCm5n7M6gBzrp7k36/0/eXP
2Zm1W0yfOCrWB8Fjge9qVylVd6SC8zY17/VhYMvjUzjW8nbJhgjnBNf8hTIuUw76
eCuc0cFF2bEbOCf+PDaQzkJ82GJ8p/RsB48m+LygmPpGCeFz8DG8Cilrj8f8p2Sl
3sd7uOpVZCCiPT+hGQUqITQIh4qCyPhMMXItdVHcMDdRiquAnZ9mU5mMTlxWwl18
q9EQC2NQee4beYMqfcj3Upy2fNoascHUUIfUw4ejikh4lIHuE5g=
=tSeP
-----END PGP SIGNATURE-----

--Fa9aGlG9JFzA7spW--
