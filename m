Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D78EA606A32E
	for <intel-wired-lan@archiver.kernel.org>; Wed,  2 Dec 2026 00:22:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ZO1IoJ4h;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=M1SzKg6C
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B03206084B;
	Wed,  2 Dec 2026 00:22:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B-C0U85isxDE; Wed,  2 Dec 2026 00:22:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 11EA16089F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796170933;
	b=DoZT3BIA/epGqIuq/U6jWZiwn0WZbPAmS3UP9yDLgojuyew0z+9kEwBnHvyXhywGOolA
	 yNoM7yNLnpJzP++sGuwKpR+dUaR+0Y2LoPcPMX01QjSaGEDuXWy0zKBgdcfGy1of0OSkS
	 NXwWv1f7f376aZ8p3it9/uL2vdWcodBtkPpRuAztnAAZfGKjDMps7DOwEBcnpDPdiTby/
	 3D/S1Slucvh9yo56W2Sch5I+bEN1KwZdawFlvWrDzHcA+5M4cryR28E1EExiv46x/LVgE
	 rJZ3xMTMRwzOUNo2P0HJUzSCylZarwiHDQJiCV9niNpbnRBDaYRPtF8KunUzvGpoFCg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796170933;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=lwVjd2GX05IcaoMAe8YBXccVC/jYVoOXoAPM1hbryxI=;
	b=gGMRm74IofuZrsX0AiUV5K4NT6jgOtYOd3biuETn/T8ADq5mmlQtkFLyXUSr67O8HRFb
	 tBxBZb5sRbLHGuwFxmxEC4UNHn4THgoUsXXl+id+h5cpg8EPEKm0GL4S54Io3xRMDWJXE
	 tbxuOBezWaMyO70EGux3geJ2jbgDIe3FUIGJqj5CTnpyGhvcCOBsJ1hKgqRSsYGgJmuzu
	 h2HkXYktbdMCQtZq9MEOsdVqk+xrGb0zsr7m8q+EJfVZYKzjh+KB2oN81M4cLbbJYJvmR
	 /XHBDrQnOl7FmG9j8KYQh2gIVbr5JR+pJ16TjTthj/PqjPNIISRujgasURtygkKOHXA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=none header.from=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=M1SzKg6C;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796170933;
	bh=lwVjd2GX05IcaoMAe8YBXccVC/jYVoOXoAPM1hbryxI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZO1IoJ4h5d1bBemSHIeoRlIB018fjEUaWuTc2Tmj3FN+YcjRdFt8ygbpNUaYVVgzM
	 MKAop6SOZx757vtQaLL0292ijPjZX8mJSluoyo9fvT+dhg6gCr4yC3CxWGd+ZZNv0q
	 ZdcqXzLDgU5Q+BN0ZFSjMfVVEjyLtOjy57zXTL0i5nK+15rhP1M5SBj7iu7ddazbm3
	 YkyWgKI0yEsOVS55xpm0GHmZAozK8KleR/c7N385iF+wK/bDFT0d7qtJG2/7llxNVl
	 n38hty1Sq7cR1zTNG20KpTQT23WMRr4v6LQ2EE57yw9dWJL8flfHbWzdz8Ov5CmYFb
	 a10hehGeRC8sg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 11EA16089F;
	Wed,  2 Dec 2026 00:22:13 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id DCFEA2BD
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 00:22:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id DA5C66089F
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 00:22:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C9Fz0dfHjDO1 for <intel-wired-lan@lists.osuosl.org>;
 Wed,  2 Dec 2026 00:22:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B37A36079A
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:102:465::203"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:102:465::203; helo=mout-b-203.mailbox.org;
 envelope-from=antonio@mandelbit.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=M1SzKg6C
Received: from mout-b-203.mailbox.org (mout-b-203.mailbox.org
 [IPv6:2001:67c:2050:102:465::203])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B37A36079A
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 00:22:10 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA512) (No client certificate requested)
 by mout-b-203.mailbox.org (Postfix) with ESMTPS id 4jfJNb0BLKzLmMb;
 Wed, 02 Dec 2026 01:22:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1796170927;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=lwVjd2GX05IcaoMAe8YBXccVC/jYVoOXoAPM1hbryxI=;
 b=M1SzKg6CM8AwENbQ5QwBjtzKwPdx5Gcnf7xE44FZNgVyFoLl2yQ5DsmGAfiHfJZZXXjgYq
 xWeYDxXWHp50dJ7Z2jLRIoAIuvP1uw0BQNY100H6753Eer33fNmjnx7dj46P2gJLO76PGF
 dUwfphDxne9MDoraCxP8apACJl/JYybteZHFme5WgKI5+N2yef8OpMrPAv3TnLjdO54GYB
 V0DKCw5udGZo+iED3X9NzkWkkJtebjqvEThagsgl94FHqlwyUX1TduNIub8tBcrDIqlFbu
 agpqQ18Swh5Nm5zRCVcT8m6eu4Vm0OH2bbUk8eqr5eU9slYynA+0zoZ2W7ZsYQ==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates
 2001:67c:2050:b231:465::1 as permitted sender)
 smtp.mailfrom=antonio@mandelbit.com
From: Antonio Quartulli <antonio@mandelbit.com>
To: intel-wired-lan@lists.osuosl.org
Cc: Antonio Quartulli <antonio@mandelbit.com>, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 janislacis06@gmail.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me,
 sriram.yagnaraman@ericsson.com, kurt@linutronix.de,
 maciej.fijalkowski@intel.com, hkallweit1@gmail.com, joe@dama.to,
 rafael@kernel.org, sven.auhagen@voleatech.de, netdev@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
 bpf@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net v6 6/7] igb: resume the device before changing XDP or
 XSK settings
Date: Wed,  2 Dec 2026 01:22:03 +0100
Message-ID: <20261202002203.3137573-1-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179616364113.3146.14418828915964343531@kernel.org>
References: <20261130213740.3323814-7-antonio@mandelbit.com>
 <179616364113.3146.14418828915964343531@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jfJNb0BLKzLmMb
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Is this check in the right place, and is running the right condition
> to gate it on?

Right, reproduced: removing a program that needs 3K buffers fails after
a resume with the interface down. In v7 the buffer size is only checked
when adding or replacing a program, and a detached device only gets the
software state updated. Adding a program is still checked against rings
that a resume has just allocated, i.e. against 2K buffers, like on a
device that has never been opened; computing the size from the MTU as
igb_set_rx_buffer_len() does can follow separately.

> Does this guard cover a device that PCI error recovery has detached?

The double open is fixed in v7 by the same change. The XSK state during
PCI error recovery is pre-existing and will be fixed separately, with
the other XSK queue issues.

> This is a pre-existing issue, but this guard also requires
> !netif_device_present(). Because of that, it doesn't catch the state left
> when the igb_open() call at the end of igb_xdp_setup() fails:

Pre-existing and not specific to resume; it needs the program change to
be undone as well, so it will be fixed separately.

> The commit message gives the cause as "__igb_resume() rebuilds the queue
> counts and the rings without RTNL". Does pm_runtime_get_sync() also
> serialise against system resume?

No. The caller you name runs on system_freezable_wq since fece8420e76f
("xsk: freeze deferred pool teardown without blocking unregister"); the
system resume path rebuilding the rings without RTNL is pre-existing and
not addressed by this series.

> The return value of pm_runtime_get_sync() is ignored because, after a
> failed resume, the callees "find the device down". Does that state stay
> the same for the rest of igb_xdp()?

It needs a resume that fails with a transient error, followed by another
resume that doesn't hold RTNL while igb_xdp() runs. I've left it, as
closing it would mean taking a lock in the resume path, which is what
ac8c58f5b535 removed.

> This isn't a bug introduced by this patch, but igb_xdp() is the only ndo
> that this patch resumes. Do igb_change_mtu() and
> igb_set_features()->igb_reinit_locked()/igb_reset() have the same problem
> on a runtime suspended device?

igb detaches the netdev while runtime suspended, and dev_set_mtu()
refuses a detached device with -ENODEV before calling ndo_change_mtu
(checked: "ip link set mtu" fails while suspended). igb_set_features()
only acts on changes of NTUPLE, RXALL and VLAN Rx stripping, which only
come through ethtool, and ethtool resumes the device first.

pw-bot: cr
