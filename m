Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.71.212.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611608;
	b=2+MYGRs3CbWJ+hUQ+uImiB72NkF6vbLaqMmOVVB933h5BNulKTZTwyvoNA5PyhcuVd8z
	 KOM11AgbW0BqAFHxWNdahgTVJmDRG5zD5tr2HKuJp2FfIsKDOwLkEizuGTJbF9T1CV4bo
	 cq0uJ2GzJP4/7fzO85FUBshUVMZ99pgh8Nczv+Pw+Z45/pjSKqqb0to+AmyH3VpwsXKWn
	 rEn7fPx1fBMAkLjL+ekHl0R6qGWZCf5QBUae2vBnu/zDpghX2MUnVEsK9HCatvrDaLcl4
	 pPnkSupOl9qxg0tmL24h7ZNmQkNjY52A3yLvS2r8ep3f1GYqxLLWTmbPJdBku6fMarA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611608;
	h=DMARC-Filter:DKIM-Signature:X-RG-SOPHOS:X-RG-VADE-SC:X-RG-VADE:
	 X-Originating-IP:X-RG-Env-Sender:X-RG-Rigid:X-RazorGate-Vade:
	 X-RazorGate-Vade-Verdict:X-RazorGate-Vade-Classification:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=taDro3vBnre5umKE3fvRm0x83S7ZlFQq5RpLimIUcCA=;
	b=aFt4TPA/6tIkXnPGLwcTeLCOa5StL6C11m4CyqUWLfXUL7nbeuMbi1+I0RJkwiyKghNA
	 V68jSDzfzPpbgYG2bF2zlV3NVCkyDf2TiHPnzWyInR04KRl0n7LKD8ET3zoLiwa0k2GfD
	 a2jwWidOJhq6QT3GsPwT+wQzhjacNxqM9uiSWmaddu6dsliqmLE6QT5wkaiBtFmSfqDaZ
	 +77q2Y0B2030+DZMMbzD9+ActCFFcjiXVtf/VwPRHRJxo0pdyL9xTLulEijf5zl83GfW1
	 3fNusYAWFmsXxC3myczJWGcmTimTQLkIc/M+1C9BN96HRmEfG0FAQXG6oYcWPi09Fxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bell.net;
	spf=pass smtp.mailfrom=bell.net;
	dkim=pass header.d=bell.net header.i=@bell.net header.a=rsa-sha256 header.s=selector1 header.b=CwBriZtw;
	arc=none smtp.remote-ip=209.71.212.29
Received: from cmx-torrgo001.bell.net (mta-tor-002.bell.net [209.71.212.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EE2D606A32D
	for <linux-parisc@vger.kernel.org>; Fri, 18 Dec 2026 16:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EE2D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bell.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bell.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bell.net header.i=@bell.net header.a=rsa-sha256 header.s=selector1 header.b=CwBriZtw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bell.net; s=selector1; t=1797611608; 
        bh=taDro3vBnre5umKE3fvRm0x83S7ZlFQq5RpLimIUcCA=;
        h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
        b=CwBriZtwCs/9+/BIKd/RiZ2hF9+KTWXQMGYWItjY4/KLdbDVTXcnSAz0N1CJ6sevfOlnpjKGaPC+NHCjzjxl2oBCsl/3YSMQrBA4Ilbs5E/WRzef6IJkJvdh80iiLmW1xbPFxQa4FojhdWjHJmhR52o8owJ0sHTZuvTHFIclCrqlKIbx7vZykEbLXJxmu0FLkeZ6Gx4PpqtiQUL1XjBdccz9SCvpLmYysiwgFUERiGLuezem0CCmdL7PwKcu636ZXH19o4c6Bt+eDKZkgWwNERmPz8eXuz2RN76V6+QNIf0k2Wk2XgLbNfpF5m0WQmL93ymfb8N/tjFCEDnkVfUuGw==
X-RG-SOPHOS: Clean
X-RG-VADE-SC: 0
X-RG-VADE: Clean
X-RG-Env-Sender: dave.anglin@bell.net
X-RG-Rigid: 6B1854AF01809A1C
X-RazorGate-Vade: dmFkZTF689h3g/I0YNiuXA0HuAdT2CR5RPj4Xddw52CRAYx9m0Q2kxyDyc+ozr6dJUU95rt+AXMyhHifMSfNN6E5r10+35b8XRFXb50Xb+TK6/d8vdMF+z4nLLQc0swDK6cr0E1zhn3G10yAPeXPChaeIamqUs3mpuZSXgz42+j9HfPSQySdYDv4zGMsB+7C1mIBWp0JxBUZkNj5jxZSUK6rd7nh5JcF7YLwyzqH8k0ymaln8w3qUqvOAG27ssmJm0N2jv2/972FCq95XUdPrHej1rKrMI/1oCwEfjTyAxjVN1wG5CwZgaUepHMzWB1k2tdKskg5qzfV9JBGFmRBMKmH1A5adyGHmjjE+Fy/40VnNpsq47nidJV4v5KU4T5Gp52xdgVp0CJRWe3q+nJCGLtpxO/259UA+gH/3Xa3XKGUzB9pGOHzOq3pkd2tPh3EDFoDw2iVC+z8OmSbuVxbIwGI8M88BkikvQy9wrJ/cxaheVuQGOAx6sXF9OwyDrdK0DuSIWpOUUEJNiWNuoKXzoOEhe56MmLc/xzjIzrmKGCtAexRLe4Mjpi2ep0vJRkP1mwusrc5/35+A23v1o9Q0/SA+Jo5CXdKloHDLC/8JKavN1RQAQHhv6tIBEm8Gf66v2oWL+Tsj2YznT+jo5Zx72aGjYvoefnw/WDUtLop5/mlp8h50w
X-RazorGate-Vade-Verdict: clean 0
X-RazorGate-Vade-Classification: clean
Received: from mx3210.local (142.126.193.26) by cmx-torrgo001.bell.net (authenticated as dave.anglin@bell.net)
        id 6B1854AF01809A1C; Fri, 18 Dec 2026 11:33:17 -0500
Date: Fri, 18 Dec 2026 11:33:16 -0500
From: John David Anglin <dave.anglin@bell.net>
To: Helge Deller <deller@gmx.de>,
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>
Cc: linux-parisc@vger.kernel.org
Subject: [PATCH v2] fs/exec: Fix off-by-one stack expansion overshoot on
 CONFIG_STACK_GROWSUP
Message-ID: <ayVgQo6YuEI-dj7e@mx3210.local>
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
	protocol="application/pgp-signature"; boundary="7E5g1n2KsCnnMRV9"
Content-Disposition: inline

--7E5g1n2KsCnnMRV9
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

When executing a binary with a tight stack limit on architectures where
the stack grows upward (such as parisc), setup_arg_pages() expands the
stack one page beyond RLIMIT_STACK and kills the process with SIGSEGV,
causing the glibc test elf/tst-dl-llp-stack to fail:

   (ulimit -s 132; /usr/bin/true); echo $?
  Segmentation fault
  139
   (ulimit -s 136; /usr/bin/true); echo $?
  0

expand_stack_locked() takes an inclusive address inside the target page
and rounds up to the next page boundary when growing upward:

  - Downward stack: stack_base is the lowest byte of the stack VMA
    (vma->vm_end - stack_expand).
  - Upward stack:   stack_base must be the highest byte of the stack VMA
    (vma->vm_start + stack_expand - 1), not the exclusive end
    (vma->vm_start + stack_expand).

Passing vma->vm_start + stack_expand points to the first byte of the
next page, causing expand_upwards() to grow vm_end one page past
RLIMIT_STACK and fail acct_stack_growth() with -ENOMEM.

Subtract 1 so stack_base is the inclusive upper byte of the desired
stack VMA, clamping to stack_size so stack_base never precedes
vma->vm_end - 1 when RLIMIT_STACK is smaller than the initial stack.

Reported-by: Adhemerval Zanella Netto <adhemerval.zanella@linaro.org>
Signed-off-by: John David Anglin <danglin@gcc.gnu.org>
---
Changes in v2:
- Simplify calculation to `vma->vm_start + max(stack_size, stack_expand) - =
1`
  instead of branching on `stack_expand > stack_size`.
- Clarify commit message explanation and note that this fixes the
  elf/tst-dl-llp-stack glibc test.

 fs/exec.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/exec.c b/fs/exec.c
index 3f301138e65a..210a84abcd2c 100644
--- a/fs/exec.c
+++ b/fs/exec.c
@@ -707,7 +707,8 @@ int setup_arg_pages(struct linux_binprm *bprm,
 	stack_expand =3D min(rlim_stack, stack_size + stack_expand);
=20
 #ifdef CONFIG_STACK_GROWSUP
-	stack_base =3D vma->vm_start + stack_expand;
+	/* expand_upwards takes an inclusive end address (last byte in VMA). */
+	stack_base =3D vma->vm_start + max(stack_size, stack_expand) - 1;
 #else
 	stack_base =3D vma->vm_end - stack_expand;
 #endif

--7E5g1n2KsCnnMRV9
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEnRzl+6e9+DTrEhyEXb/Nrl8ZTfEFAmslYEMACgkQXb/Nrl8Z
TfGrNQ/+JqXzp79Dea6QgWVf2Ah9ZTQXGsswy9emY+yQxhu0Wlk9xLIvUddaWskf
0CA3NiPP56jNEaniab0qdpEoginOl9CCBOa39HcWUBi10rcnSYzIhooXKfaJziRs
GgDG5aFi6xzHo0AeiepEx4za0TgvOqKPRlefJIDewWvMpNcpFeXExN1XYRSUiGSW
nnlOdbdAZ24hSJvKozxQHUM961+zTDcLSyvoGCiinUFssiXmHXOEM90wvCWiMjTQ
0dQr31L3l8qrAPmDBftTyyC/xkupbBVyK8GWoPfqlLiYhrul9akebAXLYhxq/qRX
p+qfa05upaVQM++0otx2IU4Oh1HjPYUvy0Rq+vEGPmaJtslDEAStnw2/8JzEh9Jm
GX76sl/ykLdyYpPP+qFqrEEdDO4PCMqS5fvByJeiB3CFLCj64DQwMztH5YHuMH0C
dXdea8VnR8AiusKPScQtkHpbLnW3P5CHsGPvcxTG54HOcZsu/A0hzv50wolLTE4F
IiGTRVWdLaIVRxe/vrHaMNMTze4BUndmG65HqL1mD+qeohL3qY8Ie0iW1WMop3WV
qCil7NEovy2ToAJW5b85KAfqfdAeXzevGXWbUSqj21DAZHgdeHf+h/dZQRSq3fIh
uXT7fyir9BOPYkTRZQ+VXmUbyf8RY8uRf2+WW6WwBWg2jF9EyCw=
=OBqQ
-----END PGP SIGNATURE-----

--7E5g1n2KsCnnMRV9--
