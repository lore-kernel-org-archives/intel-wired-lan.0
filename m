Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D158606A31A
	for <intel-wired-lan@archiver.kernel.org>; Sun, 20 Dec 2026 08:47:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=rM8fCdS7;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=f/lqviUR
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id ECC7D60665;
	Sun, 20 Dec 2026 08:47:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iqc8v59HiSlD; Sun, 20 Dec 2026 08:47:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 874D860658
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797756424;
	b=b9AJIjImRDslsQJMoy3/N7ZrQbMBXCRiyXLu4aOesgLCNtlqPQxPClhHFMyJxcLOnYp+
	 0x2BxtW+6uhdRjCFax/oXUBYgCMEGrV+FosW6xjXdFLajK1frOk4hG1ln0p4C2kwMORzG
	 JfRuZgiSazlU67PcYcKKvaFC9j0FrwOlirl/7Pjde8L9fgpiVYx5vdnIZqciJyvZ/vwQk
	 O4Daly9zTpd3OsXT2ASJnoV5W3ybG2wigkLjaG5Sug3E/zpJVVDkaO7rju1g0pF3NkRDY
	 Pyxe4Tzi2s3KpNYdZYGStdOwlO20xpkCA15DcJtxsOh6fyAVIpoKSTdGyLgOhdSeIJw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797756424;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=pNJVAharc6c3TLGUrKg83qO6qdmUtLq7l927gbl2s7A=;
	b=pSk+bWelQvzcp6IJtzgcMNSZGOHSn+cwmiSkXP7N+XMnoG457G6HmVGl8ifn2neAw1cN
	 Ie4VbmmobGn6vPm5EoWxAZ4zVYlgFSGUcHO7p0lRSofG10+5doUpp7UPWRHWL4qoVuOAu
	 stawNVr6K8RBcmYgo4D93wFxPf9I8sNB6rZ7YoejAWQ7a+yVrsktKaL3tdla4SIX61zTC
	 C9bVoIEli5qpzcwoxSyzipoLGXQkqLCnGuL2Ab7wVx8iF14/7zlRdIosreagxl/oRkrvE
	 +GgpxsiDJTsAoMrI0p/HrvQvCchdrkcNHJvvai/nuyH1wHbZ7vdkt2YttkPTqH2AUBg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797756424;
	bh=pNJVAharc6c3TLGUrKg83qO6qdmUtLq7l927gbl2s7A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rM8fCdS71nEQpqLjNhH3jz/7ZL3HktiflUSbxKz0hbVs/v53oPzDPWIPYeA5eMcAU
	 aOVuc3Y4xyz27F7sYhFLZEIXLPiIKdNqjhiTjexOvWceoq4PIRoaOpZlmK3Z/v6FvO
	 yoSyrs4gLb45cRfkuEEBZtll/6sImczSEUNpoaMahwNOFf8c7yH0G+hfhbHxXUgWJR
	 kn+l99M/wiRG/X+/SkZsjD9DvCPCNPfy4dZtbuIlMVyO4HY8Sb5m/LXh0Wzlz6tVIQ
	 3wK8apxqN/Wy0yfku7wxRp5S1HH7NfhOqDEBEce7rNZ19upUS8BZvkk538WYoKieAe
	 5ZfDjpQsAlynw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 874D860658;
	Sun, 20 Dec 2026 08:47:04 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9081FD32
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 08:47:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 816D3400E6
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 08:47:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M-c1MXMSN5F3 for <intel-wired-lan@lists.osuosl.org>;
 Sun, 20 Dec 2026 08:47:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 972834009D
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=117.135.210.3
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=117.135.210.3;
 helo=m16.mail.163.com; envelope-from=zihengw03@163.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=f/lqviUR
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 972834009D
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 08:46:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=pN
 JVAharc6c3TLGUrKg83qO6qdmUtLq7l927gbl2s7A=; b=f/lqviURx1L3VqD3Vg
 ltnoVjC7GrrOcFqbuZ31o3dKdDZNuQ6b7Ya+OmopVMKBgdPS4vEgQV1nFGEW0Mmy
 hU2AP4pkx7fnxjzpDsUX6SqZ2o/FI57hmij+mLcwFmyFkrllYydERB2n78qKAt56
 +A4JIvHrYhpUE2pOuYJV7dAE4=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
 by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id
 _____wDX_7zklSdriWXePQ--.17160S2; 
 Sun, 20 Dec 2026 16:46:29 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: netdev-bot+sashiko@kernel.org
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] e1000e: clear buffer_info on ring setup failure and
 guard ring free
Date: Sun, 20 Dec 2026 16:46:28 +0800
Message-ID: <20261220084628.83160-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179747088502.3147.12514557710100646658@kernel.org>
References: <20261214132621.227871-1-zihengw03@163.com>
 <179747088502.3147.12514557710100646658@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wDX_7zklSdriWXePQ--.17160S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7CF18CrW7JF48trWUuw48Zwb_yoW8Ar48pF
 WYga98trs5J3sFv3Z2ka1xKrZ5CayfCr1UGwsxW34akF1YgF1SqF4S93yYka17ur4fC34v
 9w4vkFyfGrWkAa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UOeOJUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7QVDk2snleVcPAAA3k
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> Is this description of the crash site accurate?
>
> In e1000_diag_test(), the offline test calls e1000e_close() first and
> e1000e_open() last. So the later close comes from ifdown, unregister or a
> second self-test, not from the self-test itself.
> [...]
> [Severity: High]
> Would it be better to handle the e1000e_open() failure in
> e1000_diag_test() instead? For example, it could use dev_close() or
> otherwise leave the device in a consistent down state, rather than only
> making the free helpers NULL tolerant.

Yes, both findings are legitimate.  I will respin as v2 to handle
e1000e_open() failure in e1000_diag_test() (marking the test failed,
releasing AMT control if needed, calling netif_close() under the held
RTNL lock, and gating e1000e_close() on __E1000_OPEN while keeping the
setup error buffer_info = NULL cleanup), and update the crash-site
description in the commit message.

> [Severity: High]
> This is a pre-existing issue and was not introduced by this patch. Since
> this path is being touched, though: can the e1000e_open() error path free
> the RX buffers and descriptor ring while the receiver is still enabled?

I will leave this pre-existing err_req_irq ordering issue for a
separate patch so v2 stays focused on the offline self-test reopen
failure path.

> [Severity: Low]
> Should the Fixes tag point at d5ea45da1f04 instead? That would let
> stable backports and bisection target the right range.

Agreed, I will update the Fixes tag to d5ea45da1f04 ("e1000e: call
ndo_stop() instead of dev_close() when running offline selftest").

Thanks,
Ziheng Wei

pw-bot: cr

