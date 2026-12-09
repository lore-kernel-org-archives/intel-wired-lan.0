Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21C90606A68F
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 14:13:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=y5QQzDNp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W42ADjQz
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EF6AD8103B;
	Wed,  9 Dec 2026 14:13:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tU1THdEYgxID; Wed,  9 Dec 2026 14:13:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 639D580F19
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796825607;
	b=knH+AmQcQ65TeiU12KYdbeaNMJ1MA4ufC/cUSXjnzzSkKaV5a9YwS3MwUT72Eej8TUzf
	 iHDG/s3iyKsn5x+T5IZEArP+jvCwTPVDqgmcJIRRGqsLfyRbV1vc6ETvUB6lXA99x/tyx
	 9QEzenug2lhvj8w7cUU4baOzTKah3o6ss0KVHFA0E0OvRM5CG1fW4WeI07Z/Rtqt6DMAa
	 /VX4ImQM6yqF80a4hXLzOCwhb2192V0boR9jIYc6z1ziTMJcy/2tR8TWYkR621H2reTv1
	 2QIJX02pK9QSCymzoePlk2LNkAsW2kAR3kR+gX7/9nCFPlLyoXDU2Zb2tPJcRJtBvVQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796825607;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	b=M86/UmXhziJCU+RaDe0WzyS3k71J9le+yhF84RwLmbmf9CF/KSnC0lN1vI1HMi5CkHpf
	 o9qGBU3a4NfAJ1fKQW9rbMDVBSjBSxLwWBuOhH6SOPb5osmDXgsjlHQXakm7+FrWKN59L
	 cyr9YTUMpSAwkDbGQ5ptLnpuvLoeOS2VDYNl8loE0IU/rtUBM3UmpCfP7filisT6XD1V9
	 pDsqjCzuW9M6s8BTdSvoXpjJHqnJiw7g/hyRVvJ4ZPMNsFQEdQKTGsix7hI3idJFP4ZGm
	 j6HDoMd2HqWdNxWPKVTQmGyNTM07SU1Um4gYviMU9L6f9V0F9QNfjWIgw99/PsUeR6g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796825607;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=y5QQzDNpEzQKOJoEdpMP0ECF6vIhU7ZYTKO/nBcLJRy6BwIyEWoeMbf8fQW2OYBdj
	 Ye67DOzqbIx44cfsjUQp6bJyZj02/yV4xey0vhROIfA14A6Hf3AkscjmuEcixtG6xV
	 goc3eiorMhzndPP+2gNRB+Xwrj3iUNXA37xjLyD6UqXlQ8XkL0nRz5hYUmabwwb/2i
	 fBH+E4+kaHQFXirpKz8xzhk2g1YMJV5iwo0AQgmvW8n0FKWQbX0BXU26nxtzaAh/7H
	 fZt8NyjuIDfFXCSM/mBKy/6hFzrVIfXUWU4Mbv7Q/l0SymHhWWqebqHWw+1Ok3YoyJ
	 n7xjMnVbLXmcg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 639D580F19;
	Wed,  9 Dec 2026 14:13:27 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B4426317
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 14:13:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A597940118
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 14:13:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eLaP7bBQNoqX for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 14:13:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org F12A040076
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=netdev-bot+sinfo@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=W42ADjQz
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id F12A040076
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 14:13:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0F62640921;
 Wed,  9 Dec 2026 14:13:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 405341F0092B;
 Wed,  9 Dec 2026 14:13:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796825603;
 bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=W42ADjQzTE3DpYQTQr464VDQdri1Ou7bhMG+BD+HonpwB4BRGMkb2dIN8Cj2+N9S/
 u5ZJDoFheXJOVNDv8lV6XFyqQ4WuqXkUJAc9VgK+MwCDD64jqlFjQGs7cgtbmmgQCH
 HPMmrSt+WgGrdtMk7+Yh9ITfObxkpyW3Msiu5YunCueqHBriIgwLCQ1mZDnqIrAjgI
 o8grbF1GoLAifgrvXzE+B2kw2V342x8a6laiUW2b2NX1SJ3NZ5O2Xjg0Fx9gxPY9pg
 hPUaGY34OCOcdR4FCqd+rLDEQhFyYmwZsIzkWNX7DiozIMQ93u7Qxdm5u5fl2s4MZj
 VtFPWoVer0E5Q==
From: netdev-bot+sinfo@kernel.org
To: Alex Guo <alexguo1023@gmail.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 Mateusz Palczewski <mateusz.palczewski@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH iwl-net] i40e: use 5000baseT in the 5G entry of
 i40e_speed_lut
Date: Wed, 09 Dec 2026 14:13:22 +0000
Message-ID: <179682560275.3307.11856473352484139374@kernel.org>
In-Reply-To: <179682517631.1752025.8370989447810280025@gmail.com>
References: <179682517631.1752025.8370989447810280025@gmail.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BeenThere: intel-wired-lan@osuosl.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Intel Wired Ethernet Linux Kernel Driver Development
 <intel-wired-lan.osuosl.org>
List-Archive: <http://lists.osuosl.org/pipermail/intel-wired-lan/>
List-Post: <mailto:intel-wired-lan@osuosl.org>
List-Help: <mailto:intel-wired-lan-request@osuosl.org?subject=help>
List-Subscribe: <https://lists.osuosl.org/mailman/listinfo/intel-wired-lan>,
 <mailto:intel-wired-lan-request@osuosl.org?subject=subscribe>
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
