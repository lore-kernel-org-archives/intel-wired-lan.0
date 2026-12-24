Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 626A2606A31A
	for <intel-wired-lan@archiver.kernel.org>; Thu, 24 Dec 2026 09:09:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=u+zl/eyU;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kUOKb8eF
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 32CAA40D16;
	Thu, 24 Dec 2026 09:09:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l1lApQZyL2DN; Thu, 24 Dec 2026 09:09:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 89E9840C24
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798103376;
	b=exa2gjyMK9vQE01/ykd7nnW4jIEGYK0YmWqnLVyD6OnRayjE0Fu/5DD0Bb0fu1u+5x2U
	 Zxno2v5XoNb66g+J07m09Q7z/MehyUahjA1Kqze5N5FbHvKDRYZF7gFw7ZWGPUvXqYCkE
	 Eh9msczdzycDbk6hL6qAZYJtjzJVd4uVu22tFCpdhuACHBmSmRKOrc6OcCDyd2k5j5PzZ
	 GCeoeNcQ96bZFQUDMG2hnVI42bjZ8/gG/D7fSOOnH3mjpIHkxxyBw0MH7LO9I6IIcWcmW
	 fRryHBRfoXKs7sl8wkgzwQNXdW1h9o9Bo9s0x48qXbeP0iL9oMXpuClPF5gCkYI6CvA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798103376;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=Ye8AlvKeqEQMGvLlNprh00cNqOdG2OP+AQd4Fj50/wg=;
	b=heRxmOLPMwGX4m9WXj3s2bIXOMG6KjQ+2hnjDhW+O9qsYE7PG4aaBncQT0V1+ASWZPzt
	 NthxQj0dsb4b5woKrtH7l1r4U72hD7OhkcLKnNaw3lRww0U4qFBpwSjLkCK35mULKk0el
	 WXDXxw4wnBrQJgK5CFYRB9MhacXL1ykLXrfptRv6l+n+R+Pfv69V895zM8LZz+rAIrsAz
	 UVbKk2Ads2XAMaAVvLretLee8+w3Gl4VesnH2hPraIc6w4Mm0pQLJBriQir8e+nGgGP9c
	 52NQh6CkDiNG+JrEUO9n7b4bQ+kZ+Gj7A6ca17eGYr5vUFLNQJh5yL6TAca5f5AfuBA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798103376;
	bh=Ye8AlvKeqEQMGvLlNprh00cNqOdG2OP+AQd4Fj50/wg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=u+zl/eyUOuhSYJlzRbN5e+mmnELWm/PIA0MLl5KjMAGAgYreOq3tuhImFPZ9mYRc9
	 vE9RWYjibGd7LiFgYzr2+GQVJ4h1Oh+Zif5D6EX8R38X3FH1VwXKJXyoaFUZN9lJ7p
	 EmStqe41COao2ErXmsk9vyRC1NZQmqCjjTayhCjMA7idjzeHck5PN7rouez7CCBxOL
	 LLggs33ZQGRm2yCFdHuBUzJcrzI6VKZEBOVcubRhOADG2OAH3/9iWDaMIzIrkKVveL
	 l/+viYZve5coTGncnGBztvRBPEP+3Nfu+tyij3jIcIYlsDWvu8r79RDKRpPsB/QW0Z
	 Vct5s47OB6T2w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 89E9840C24;
	Thu, 24 Dec 2026 09:09:36 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id B7A071A6
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 09:09:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A96EC60B20
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 09:09:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D3ntyTbkzW3T for <intel-wired-lan@lists.osuosl.org>;
 Thu, 24 Dec 2026 09:09:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 161B560B19
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=220.197.31.2
X-Greylist: delayed 137 seconds by postgrey-1.37 at util1.osuosl.org;
 Thu, 24 Dec 2026 09:09:33 UTC
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=kUOKb8eF
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=220.197.31.2;
 helo=m16.mail.163.com; envelope-from=zihengw03@163.com; receiver=<UNKNOWN> 
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 161B560B19
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 09:09:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
 Content-Type; bh=Ye8AlvKeqEQMGvLlNprh00cNqOdG2OP+AQd4Fj50/wg=;
 b=kUOKb8eF/frP3QEopTcg0BAiSDQn9e4T7iToWq/eM9zTP2E8HD5Ib617OfDDSf
 VRN1DxDqWUKIkqIPTeacE6PpOblt/EZO+5BNZLAtH/Ufp9ND6q3iMK9ORPofm/de
 PfuAg54FcYKrzkFpFXFXGbOp1K1cag3QWomhO1n2mzaHA=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
 by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id
 _____wD3Rx6q4CxrrvdZRQ--.29132S2; 
 Thu, 24 Dec 2026 17:06:51 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: netdev-bot+sashiko@kernel.org
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] e1000e: close interface if reopen fails after
 offline self-test
Date: Thu, 24 Dec 2026 17:06:50 +0800
Message-ID: <20261224090650.230714-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179804091342.179043.97271594620538072@kernel.org>
References: <20261220084649.83189-1-zihengw03@163.com>
 <179804091342.179043.97271594620538072@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3Rx6q4CxrrvdZRQ--.29132S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7JF1xWrW3tFWrGFWrur4rKrg_yoWxuFbE93
 WkCFsrJ3yUXrWYya1Skry8ZFZxtFWUuryjqr1vvw10qrW5ZFZ5WF4S9as3Zw1vva93CrZ0
 kFWrZrZ8Gw4F9jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
 9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUUPfHUUUUUU==
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7gtImGss4KvGcQAA3O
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
	SPF_HELO_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 23 Dec 2026 15:48:33 +0000, netdev-bot+sashiko@kernel.org wrote:
> - [Medium] When e1000e_open() fails after an offline self-test, the new
>   recovery path leaves the PHY powered and the link possibly up, even…
> - [Low] The patch has `Cc: stable@vger.kernel.org` and `Fixes:
>   d5ea45da1f04`, a 2016 commit, so every maintained stable tree is a…

Thanks for the review. I have sent v3 as a new thread removing the
premature e1000e_release_hw_control() call and setting if_running = false
after netif_close() so the existing !if_running block resets and powers
down the PHY and releases AMT control, with a backport note about
dev_close() for older stable trees.

pw-bot: cr

