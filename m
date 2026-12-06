Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796579250;
	b=BlZh9FxtTCWXOqjXJFEXv0Kx+l13CMEy3oXtESqgIXO2x4PE00GlzKCcLRDbimJGkPrg
	 qqICun3gW1Yr3s3RAFR2PhnDtu6iKuYvY8bl8nQyAaaQy5IOILzaFd7Wczk9kvjnNfNzV
	 6bsFEaikA2IwSp6E8Re6ArgE+R5OvLuGl3iieTGEkiGXfHRMpUl/1IQppeuWjzrtOJBxs
	 ltLEoo9lYvHLajZ7j8l/1TDRWKa7BDgoNTn10XCDhWpjmvx99JEYP1B+M6jcCm3CCxPJX
	 gKjzFVUD27zLYLi82kHOj18CPE/m7+DP3PTFAAJ6pdtEy8eOzfZ7mHhZYcnCod991IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796579250;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=itJe0o/rfTrZNvNUaBNwC7TcBlzubdCnymy0fCwijAw=;
	b=13ILCj6DUjUdYvnOovSSfPQ9J70TRBLPOEDtEBsRk9JsbvXgXPFIX7GaEqUyWmSIkyVR
	 bU22jt2jp3/Lo6isLMduT8LxMi7VdBjlVHFFAawiCXbcAgIANI+rqUTeYTW9zuRqrNl6y
	 0U1Y0yZYs8AoppISwOxTti+4dKYJ0wTJ5+qa9fJE/OSfAOnRledCLgMfNEBmDer7yL3ER
	 cDNZXMXNPJS0XlUJq33M6zwwUNRi1GiEGZl8N4pfQbxwyrSKRk06YURC5Four0TKtBZG9
	 fTwY6+ov6KYFurXoOpN53rxY3sokqReoBUQG470bn1CpFFS7DRQaGtoksHFNL6cWh2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EzNSKF/7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8916A606A68C;
	Sun,  6 Dec 2026 17:47:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EzNSKF/7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64B9B1F00A12;
	Sun,  6 Dec 2026 17:47:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796579250;
	bh=itJe0o/rfTrZNvNUaBNwC7TcBlzubdCnymy0fCwijAw=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=EzNSKF/7t9YRmPrfKg5kwRDOhiA9H3EOgoqWQmiDX1TbOFzDfmD0JOoNzlBjbBQp3
	 vzqiXyi4ukprkG8M0wcsS9ovXKZcPCZmoDyJFDg1GrDgbpgh0Nj70U/oeuLQ+B/RO8
	 KY40FSugKd5z9loFJkhUaeez21uyioMaAkdPbqUToe8wXVW1/ZbL+4/jm469+FWPVb
	 CwGv0qH+bC4tOcOp/74m3mV+s3S0DVqWWSFKScyPhyItytxMbpoAeJSMILKrC2CzOv
	 BS3Ky9iq2wVYebncDpgcDEk3MYVZv9Z/GYRF1I6nog1rc69MCt+2ZLy/kea+KKkpCq
	 oDzcaHhKzw4Bg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59ABB3808236;
	Sun,  6 Dec 2026 17:47:30 +0000 (UTC)
Subject: Re: [GIT PULL] parisc architecture fixes and updates for v7.4-rc6
From: pr-tracker-bot@kernel.org
In-Reply-To: <axVbALKY8oOkoSw0@p100>
References: <axVbALKY8oOkoSw0@p100>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <axVbALKY8oOkoSw0@p100>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/deller/parisc-linux.git tags/parisc-for-7.4-rc6
X-PR-Tracked-Commit-Id: 5b354368e9b4a0219a4c7585387048974e3627e1
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 3056a4a23e22dba4a8522e14e0ad649a620cd7d0
Message-Id: <179657924891.2698207.16909078154904765405.pr-tracker-bot@kernel.org>
Date: Sun, 06 Dec 2026 17:47:28 +0000
To: Helge Deller <deller@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org, linux-parisc@vger.kernel.org, James Bottomley <James.Bottomley@hansenpartnership.com>, John David Anglin <dave.anglin@bell.net>, Matt Turner <mattst88@gmail.com>, Zhang Jiao <zhangjiao2@cmss.chinamobile.com>
X-Mailing-List: linux-parisc@vger.kernel.org
List-Id: <linux-parisc.vger.kernel.org>
List-Post: <mailto:linux-parisc@vger.kernel.org>
List-Help: <mailto:linux-parisc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-parisc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-parisc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-parisc+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sun, 6 Dec 2026 13:54:24 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/deller/parisc-linux.git tags/parisc-for-7.4-rc6

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/3056a4a23e22dba4a8522e14e0ad649a620cd7d0

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
