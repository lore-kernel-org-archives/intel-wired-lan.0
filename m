Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D661606A31A
	for <intel-wired-lan@archiver.kernel.org>; Sun, 20 Dec 2026 20:27:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=9SXfyb40;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=ZLKpcR5S
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4619C80DC2;
	Sun, 20 Dec 2026 20:27:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UcaDEAnjFl1y; Sun, 20 Dec 2026 20:27:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 70FE380DC1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797798425;
	b=D7+v9/+VosLxsmb6epnkpZvTRZ1UMtzb3Lcy9/jyuly2MydxEj2QXclHht3J16ao9gJc
	 Nypru1Diwrl5whfp3dTkxWd3XuerCTRqazRmDSB9AJVTpyesNd2MS0mKG9uZKRbyj8t9v
	 lvPJ9U5s0lxJC2B3Ku+02twZhCgqXCLQGqXZjYcseps+NCrJy0qgd7AgnPuKXoIAuQ+gD
	 EjexAWAJI83tLu6+fxErbnw3Ga21XsNYoQv0ntDm4Qfrcd9PJmDMqUaJEcTsknuzoy7R7
	 5bUKZcU+4CxpY453JjGiUiAz/LRVO55bbwPz7RHCDWDMd1r+lt2ux1Xjrfp5eW4jEfQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797798425;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=pXnmBd6/qD85zpXFjPnyye0SPHYjdVopk8m5vowDmVI=;
	b=ObgPgXHFW3CixrqsJWzdMGotPnPdhdsGken4FXs+rHO6l5VuTLFuU2Iq1s7+TnnKIaRc
	 r1y8V/UJmp4B32j0hbC5GRciLMWaVKP7y2kujC/2Dqdo7P0T8vv6XfZ9xr4C0b4gXcuLn
	 /fozBXJcgSSOzHnXyC6W8J8EVeHJTUmwc38sD0SnEur1kptl1kOqrO2c9+fNL4VYuI8nG
	 zHZ7XQJLQKtiK6dU/ZgJs7X+HGsTVgBJP61B58ork5w3w+aD3tUhrqTs3yQ8X614AM2Ki
	 B3dDUmAKJ0HRl7VttY3AwVPtU2PnV1Eord2WsVe36sIu+RQ1nsPEJdaDsbgCowWOwbg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797798425;
	bh=pXnmBd6/qD85zpXFjPnyye0SPHYjdVopk8m5vowDmVI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=9SXfyb402vFXD/ixwqSSx97FYSZXZgW3io5avJ8ZwiI75pfuAbNSO7Z6wtpgnS1cf
	 XuZQv4M7VqV47WUyFV/PhTXUxDPpnddFqoP5F2xuGV6iCai/Y94ltmCN5q5uoionpR
	 W56RxE4DzdnlQKaZ1n4iW78PbZnFSzjSqsU3BhZveaVA3BmLNH5WUQASOssaagNrk4
	 S5vH2oJL/X9Rgha6fWni0P+YqWOsb/QWEP/cZZ0l4Fbzvb74JJZWLuCrEpGv/SHvvZ
	 G1AXNGmRySqm9lV45qbfAec1lm07VgVHgACZJrYSqgehCY1ZRvdivp2uji5WfXo9Ai
	 eQ+pvxmsEj2Fw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 70FE380DC1;
	Sun, 20 Dec 2026 20:27:05 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5ED822A8
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 20:27:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 458A96061D
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 20:27:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HzSF06y-S9uo for <intel-wired-lan@lists.osuosl.org>;
 Sun, 20 Dec 2026 20:27:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8B62D60613
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=195.10.208.46
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=195.10.208.46;
 helo=mout-b-106.mailbox.org; envelope-from=antonio@mandelbit.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=ZLKpcR5S
Received: from mout-b-106.mailbox.org (mout-b-106.mailbox.org [195.10.208.46])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8B62D60613
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 20:27:01 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-106.mailbox.org (Postfix) with ESMTPS id 4jstGV4Br5zNkVk;
 Sun, 20 Dec 2026 21:26:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1797798418;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=pXnmBd6/qD85zpXFjPnyye0SPHYjdVopk8m5vowDmVI=;
 b=ZLKpcR5SPvdZ+K8nBOpAo+hoQrCm72STlZqYB9z6P9CnTYfog3jqLTV5POn9eebAvjHG7k
 Ey3eH2OcKGAiU/HTTEcu5d/8oTQC05IaN3FhFdZGwiAHNoi741SE0PBgWuVB59JKcpfpmN
 NeII8bMIZ1pJSkKcfuf4EM7EA7nzb9+bRpbzC+KQx1Q0UgBRAKW5BSbkTaTZsdvW08HKMB
 e4DCdisjtaXmL0i2YG7TTlwqpticPgZDiqdaiq0ajmqKOG4pXweb61976PXmQSIhcIClck
 51FJU/2LnLVeFGglBtp3SWsW7HSmN2QqzGI+mILNq32iJTJsKB03u5Mg7VHR6w==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates
 2001:67c:2050:b231:465::2 as permitted sender)
 smtp.mailfrom=antonio@mandelbit.com
From: Antonio Quartulli <antonio@mandelbit.com>
To: sashiko-reviews@lists.linux.dev
Cc: Antonio Quartulli <antonio@mandelbit.com>,
 intel-wired-lan@lists.osuosl.org, bpf@vger.kernel.org
Subject: Re: [PATCH net v10 1/5] igb: resume the device before changing XDP or
 XSK settings
Date: Sun, 20 Dec 2026 21:26:50 +0100
Message-ID: <20261220202653.114253-1-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-278092@kernel.org>
References: <20261217154909.2455384-1-antonio@mandelbit.com>
 <20261217154909.2455384-2-antonio@mandelbit.com>
 <sashiko-outbox-278092@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jstGV4Br5zNkVk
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Can calling pm_runtime_get_sync() here deadlock with igb_runtime_suspend()
> over rtnl_mutex?

Yes, and it's known: in v9 a patch avoided it by only trying to take RTNL
in the runtime suspend, but it was dropped at the Intel reviewer's
request, as the cause is that igb's runtime suspend frees the rings and
so needs RTNL at all. The cover letter lists it for a runtime PM rework
in net-next; until then igb_xdp() is exposed like ethtool and
igb_open()/igb_close(), as the commit message says.

> Can holding adapter->rpm_lock across igb_init_interrupt_scheme() invert the
> RTNL -> rpm_lock ordering when SR-IOV is enabled?

Right, that's the narrow case the cover letter lists for the same
rework. The retry hitting the fallback every time comes from a resume
retried after a failed one not clearing the previous interrupt scheme,
which predates the series; v11 adds it to the follow-ups.
