Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CF83606A31F
	for <intel-wired-lan@archiver.kernel.org>; Tue, 29 Dec 2026 15:07:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=S84TFwlL;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=aGMiuftH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 41DC380D66;
	Tue, 29 Dec 2026 15:07:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ndYaChNxXcTv; Tue, 29 Dec 2026 15:07:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org CA9A880B1B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798556819;
	b=F8YLMz2EeIkds5uIPp6LrZ1JZhnm3Btn5wue+FZnKI9s+Ecl4OYyLwgoEz7ujTTtifGe
	 3wFVaZyXsLv9NXD4j1KShH5/S6oCVFHhG+/rgpQpFiP1a5XA2mm0tBDwS8HuEuy+vuq4P
	 nnMnyGnnOG4Wl1Z8w1WlEsoWHRNw0eRTVA7hMFNqCkBEo7MNP6iIgCJdoVKzjBOf/c8Rq
	 2j5kWm1E5oU6digLSC4w2SjsA/JMeX8zIKIENSCLISLpuSoOeJg9/wk+jKyVbQ2pPMXkn
	 edxgqTepK9s24e38ubxXnh3mj7+6c5R3r2MBR5zWjg/b3zo8dDUMnXm9Wx4eQsb8zVQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798556819;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Xyw03eKRUL+E1h8SXba5cHG7Z8VX2l9S9z1/UiTCOg0=;
	b=rEdxCpfa5qiAchR8JMqG3SxMECdQHYCUdC+46svd0vU4Pg8nYx8e98b3ooSazfHtqdaW
	 3d6uFgcF52plwJkorqaomftmYCEArQMaqMhNPj8jIMsPDs6ZbqkfcacYHo3STOa74CWos
	 vJ7+IQTiE2mc8k7GfALxlk781XvM4S3xZ90XJLH2dLEapotcJ8LM/a88yOOaskAdZXIUX
	 qc9Kbilq1Y7/AEBlnvk/cohIiAO78I7RsWR2CQCDQvrW3wKfxAWBXf3g0MGYNfTwGiraG
	 FE6ue8A1boXAOMa7Rw24v/JUyTcWbAZtfd1wl+a8WUifAeS8Ru1eUZpG2GlUTSVWl7Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=aGMiuftH;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798556819;
	bh=Xyw03eKRUL+E1h8SXba5cHG7Z8VX2l9S9z1/UiTCOg0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=S84TFwlLe2TCmFjzWigHXqGCsbMOckSRnnYI9Q8OIhpjKw7qUCBzYRRSVvkcfatZE
	 tvqS10HtSZtJ6aYqm1RpthzY6o1vnvITuSQHJc9gEPjCRjpRSrfh8xpXwxGQscBiSB
	 DnnHYV4TxRYehWLpLqZBOMkqfNM0aXkc/t9Npe20DgU8X6bAFpCc50GlEodeGXo/n5
	 NiATnoglzBIfhccc9Bx37fJ7sSaP93dLqN853feLbEqSmonpG2YUIdlo06YGMrfeDt
	 baRxQu0hNyhZO8TnGnmtSb4Qq2EKyuqbvpu7DbzgsbWi2TIo9TuhXAvTs8OUAQO0q+
	 70ddw6VdSf3CQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CA9A880B1B;
	Tue, 29 Dec 2026 15:06:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3F13B1A6
 for <intel-wired-lan@lists.osuosl.org>; Tue, 29 Dec 2026 08:40:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2512580880
 for <intel-wired-lan@lists.osuosl.org>; Tue, 29 Dec 2026 08:40:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dtLpd3RU7o2g for <intel-wired-lan@lists.osuosl.org>;
 Tue, 29 Dec 2026 08:40:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 54C0E80882
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=117.135.210.2
X-Greylist: delayed 159 seconds by postgrey-1.37 at util1.osuosl.org;
 Tue, 29 Dec 2026 08:39:59 UTC
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=aGMiuftH
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=117.135.210.2;
 helo=m16.mail.163.com; envelope-from=junlin_0118@163.com; receiver=<UNKNOWN> 
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 54C0E80882
 for <intel-wired-lan@lists.osuosl.org>; Tue, 29 Dec 2026 08:39:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
 Content-Type; bh=Xyw03eKRUL+E1h8SXba5cHG7Z8VX2l9S9z1/UiTCOg0=;
 b=aGMiuftHidsTkNsMH5b7nR84p7zUqVl74rrUv2ebcz9PlQo921RcAONLk+lp75
 VdqH8iMagn0GhAQ0koLkcdQ0+dVnLEQKtRSbKosFSH0IyM2R+dFhrz+oQGEjtzb6
 2K+Xljx3vfMLpvTRqQinBV9BD7/j/+0ccbtBhEpWFlQ8c=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
 by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id
 _____wDHpBAScTNrbFdvSA--.38914S2; 
 Tue, 29 Dec 2026 16:36:35 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: netdev-bot+sashiko@kernel.org
Cc: Aleksander Lobakin <aleksander.lobakin@intel.com>,
 "Anthony L . Nguyen" <anthony.l.nguyen@intel.com>,
 Przemyslaw Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, stable@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] libie: clear FW log state on init failure and
 deinit
Date: Tue, 29 Dec 2026 16:36:34 +0800
Message-ID: <20261229083634.2225025-1-junlin_0118@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179844934408.179043.6308138078126940335@kernel.org>
References: <20261224090543.230473-1-junlin_0118@163.com>
 <179844934408.179043.6308138078126940335@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wDHpBAScTNrbFdvSA--.38914S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7GrWftr43uw43WF1UtF43Wrg_yoW3ZFX_ur
 ykZr48W398WF4DX3WrGr45uwnrKrWUZrn5Z3y0gr1fGrW8A395uFZY934SyF4rG34xZry5
 A34fZw45J34IvjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
 9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU0xHU3UUUUU==
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC3BMIm2szcRNIvQAA3T
X-Mailman-Approved-At: Tue, 29 Dec 2026 15:06:58 +0000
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 28 Dec 2026 09:15:44 +0000, netdev-bot+sashiko@kernel.org wrote:
> - [High] The fix is incomplete for the 'deinit -> failed re-init ->
>   deinit' sequence that the commit message claims to close.
> - [High] The new NULL/size check in libie_get_fwlog_data() does not make
>   the event path safe against teardown.
> - [Medium] The new guard in libie_get_fwlog_data() treats a non-NULL
>   ring.rings and a non-zero ring.size as 'initialized', but…

Thanks for checking this. I looked at the ice_init_hw() unwind path and
the ring lifetime/locking across libie, ice, and ixgbe, and those
points are right. Addressing them properly would take a larger refactor
across all three drivers, which I cannot test on real Intel hardware.

Please drop this patch.

Best regards,
Junlin

pw-bot: rejected

