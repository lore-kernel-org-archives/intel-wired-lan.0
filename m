Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B709C606A31D
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 01:21:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Mxab0QFi;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pEsBUobn
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 88726605D7;
	Fri, 11 Dec 2026 01:21:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0zRkUMAU0aqp; Fri, 11 Dec 2026 01:21:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8CCD96064E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796952087;
	b=EMQZuq02K9s21m//hmH9t3hlNIZsLOGjdy1SqXfbNxQ0vmK8pFEsKNMyHilus/wxVEh0
	 MLz6JDYgmyc9uL4kznCMZSPfdHmAhb4X7IPOI82qVecnqVB9ijEYzr6poH9IA/iY85tnb
	 t3m0Tohq7NV9+wNfolcf9PR/8F0mPUyebImpScSi4+j42Pek8Pnxx+dqO6wmxm9aV/O8j
	 QJvS+NHkNujflgo9vSvD/KUXN9RQtXgAgFOz9OL3gTx73v3Bs+/75JlitD6nsX8or1Pp8
	 Bj5TsndE7vRoqmHL+DhGyndTJPu7tydEOfUjwkqcmc6XwvhLNWISFKSSNMRvvshNLSQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796952087;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=0zWTmcNptSVVNrw3fyy4Wed6YbLlK906KOVchpLl3Ls=;
	b=MeVl63Jy1qGP0CcZJW0/faxFCM7MYpJ832XCnP1ZVxpMKny6+tAJD+k/4WGffVZA4joE
	 hSOncQOHBL5cqlEJnnS6oMzD2Pf/rHeTV9Cm+8ClTzHLCPnqiVpCUHnr9C/xiG9EXfpux
	 W4+NAkXO1haezyhlKo/n02uIY1MDl/Ath8PQU/dN2XuoE7QJalxfG3kCF+ciVmwpVq0ym
	 QwzIGcV+cN0KzmzWm54VtHgFWNcTarq1+O46iV0JX7G+rFs72JBjEPcujkHKjPPz1VP/6
	 6tRi+eS/3gg0gv4/rMzHUaCLStoQ61AxyPYR2ZTW39xvRknF0l1eW+kuONIqd92ViZw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796952087;
	bh=0zWTmcNptSVVNrw3fyy4Wed6YbLlK906KOVchpLl3Ls=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Mxab0QFiFOVzUoVLHLakV+Kzqq6AF5YzFWKvq+idqKbQCagvp7Udj7fzLDu/VgM+e
	 GG4U6VrGP2K2dFtSPaQyTD3Pvjo/g8YvTwXDNgmlKc29T1Xlt6HhstjkxLLAl/T0Yv
	 7LA9MB3FH7D5E3BF7TBMve+7rHUHrr27Hag+iKfwMrzpccMV7+f4hzRbphj6BQCiJn
	 JpUn2dIw6pSdjW7oYaevrOM/x8kr7sfut2mXiuhJRLvN76ytv3/4mKM4gYpKZTLCHG
	 OGKnAAnW8P4zjO/Y2bfvBhx/zej3+ahZwQIAxs8hbI7nUSCBw4cfJSZEKzN7vi3O0e
	 3lItweejK+X2w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8CCD96064E;
	Fri, 11 Dec 2026 01:21:27 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id BB38C2FF
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 01:21:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id AC9F980E1A
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 01:21:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nzq8HDKQ-fkz for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 01:21:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9B05780E16
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::634"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::634; helo=mail-pl1-x634.google.com;
 envelope-from=fxgsell@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=pEsBUobn
Received: from mail-pl1-x634.google.com (mail-pl1-x634.google.com
 [IPv6:2607:f8b0:4864:20::634])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9B05780E16
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 01:21:25 +0000 (UTC)
Received: by mail-pl1-x634.google.com with SMTP id
 d9443c01a7336-2f05bc71e01so1851025ad.0
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 17:21:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796952084; x=1797556884; darn=lists.osuosl.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=0zWTmcNptSVVNrw3fyy4Wed6YbLlK906KOVchpLl3Ls=;
 b=pEsBUobnUUCVEY6SKLomBzAU+To6wT7FUd7RkRV7e0b1kt50GQ1Ij0boBbYXBYTwrZ
 Lr7vK7THmZrRS9J7+AuHWa01axrcAVQzn54jb99BNdgG1pzIBAZDc0jw3rxLF9+U7g6t
 pnQ11N4G4LAhhI2Ty7vSss4GXfeCjZjLIbRakTbLQ1gNCjAHxmvK7Uqj3HUU2nyvMPFc
 5xL/8kXrOL9Xr3fNiGqR8FkPf8hDKVx3S2+3x1iL6fnBRTqrS+fxYVL/Sv9adEmnyaNk
 4gANZqaNvSLKcKx2TplYfQu8cr2+ScMINf0ApKcXID2uzbTi8FGf0KoRhzzi0nKjRvR3
 wE0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796952084; x=1797556884;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=0zWTmcNptSVVNrw3fyy4Wed6YbLlK906KOVchpLl3Ls=;
 b=hlGMmVyp5Sy3B0qDhb1F0iJBagpCGybXUvt+Xn7nV+DUPmXgIObFPc2abCBL4NDc6j
 8P0byH9sJzindHoW7bQdRPjm2FfkjR8kY0EAZRDsVolvOiJE3HtJVgn9xIF8C5aRGHi2
 tKPBty8dS+Q5qEvHGLeyZd7mzFZzAFtEZjZYqLDXx1w3+V2wXM7tKi0ZJkIpNkLAbrrT
 fiW03bsqFMWBs7Dhf1Kv8JApS9nfmW8QOnf/vitsMaHDfWT8xg98VQ/QzJeftnQLHjHF
 cITgsCw8HCD/koBeHtwdp+2X0xGO48WML/+6lqN7+YEyPAww/hGvh+8aMmmyY3XhsdX5
 EGzQ==
X-Gm-Message-State: AB4q+uHMfsdmUulcmb7GgCgBOqbwKko5tv2RACoTxRyNUM0NrDP1DRcd
 XjGN32jlPtFhybQRlO24SnDWkiYMH2JnRYrdAck9aOnuHJk1ipOC991GBNaNRk+2
X-Gm-Gg: AZFdTZf//hTYop7o8ngw2YcMSCIfjn757eb4m+FsZlRhuZStVtIJvVe6WwSF+to6n7Q
 MnmzR0HFzlfuDkNyMaF+sj5fNukt4fxgYI+2ZJZnXZgdPm38JEye5XOCEmM+HPBOTE2PPfUdqSM
 nafCrvERq2msZvbbeic6ObboMfUbHc+fr3JbEl+GMc3IoPOtZqbzjlnI81bqw9L9yvPNMkRQQyS
 pJ9JSBnROSLn3xO1CpAwpGYwCiXW1N4eiGeSeUiqZe4fqNXxPXJRAy+nEZhJJo2p6YtTXJ2kjIz
 MZY+VCl8E/1fqbwoxlQ3+CWFLA79Uu6W6yGUJtknvFne6HXEXhmWtithYMhEPv1sHFOXSf5ypAI
 lZj3Yd1RJ/ta7ubk7BvEtqPDhK8XCSocLLBFlfuBSlWQwhOveYdA56D1W6JlVkZklPiUpD07i62
 c60j44BP07DG7/3UDfQ6VBzpki1NQpU7Y2+nQm69fKCeM83zjD15nn7qH61Rp76KfD2D4tcwrhg
 ep0m2k49cHgVc3P1fGb4v7kAC9StHKGLcnf3g+VHCHz0NRT/nj1Pe6FvzmF6KmHhDYk3ZX5lV3s
 M29P4EhfODsL+8/3gR2Chw4QlBuE2WTOGy/8dRFmT4otwwyAeTv3gh0ibjsiWyrVJ0JpxWozG4Y
 =
X-Received: by 2002:a17:90b:2f07:b0:3b8:b7c8:a867 with SMTP id
 98e67ed59e1d1-3b8ba8350dbmr793634a91.35.1796952084337; 
 Thu, 10 Dec 2026 17:21:24 -0800 (PST)
Received: from magnetar.tailcd130b.ts.net ([103.11.48.23])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8b90e89a9sm804862a91.0.2026.12.10.17.21.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 17:21:23 -0800 (PST)
From: =?UTF-8?q?Fran=C3=A7ois-Xavier=20Gsell?= <fxgsell@gmail.com>
To: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 sasha.neftin@intel.com,
 =?UTF-8?q?Fran=C3=A7ois-Xavier=20Gsell?= <fxgsell@gmail.com>
Subject: [PATCH iwl-net v2 0/2] igc/igb: recover register access on resume
Date: Fri, 11 Dec 2026 09:20:55 +0800
Message-ID: <20261211012057.3209941-1-fxgsell@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a register read returns all-ones, igc and igb set hw->hw_addr to
NULL (igc also detaches the netdev). Only the AER slot_reset handler
restores it, so when the fault is not reported through AER the adapter
stays dead until it is removed and rescanned. Suspend/resume even
re-attaches the netdev with register access still disabled.

On an I225-V (rev 03) behind an AMD 600 series chipset switch this
happens about once a week: MMIO reads return all-ones while
pci_device_is_present() is still true. Config space taken after one
such event shows BAR0 and BAR3 reading zero with Memory Space Enable
still set, and the device's AER registers hold an Unsupported Request
for a read of BAR0 + 0xc030, the register igc failed to read. This
machine boots with pcie_aspm=off, so Linux does not request _OSC
control and native AER is off; nothing was reported and
igc_io_slot_reset() never ran. As far as I can tell a UR on a read
is advisory non-fatal, so native AER would likely only have logged
it. The same symptom is reported on other AMD boards with I225-V and
I226-V.

These patches restore hw_addr in the resume path, right after the
device is enabled again, at the same point the slot_reset handlers do.

Tested on 7.3.6 with the I225-V by clearing Memory Space Enable with
setpci for a few seconds to trigger the detach, re-enabling it, then
suspending and resuming (rtcwake -m mem):
  without the patch: "Link detected: no", register reads stay
                     all-ones, interface unusable
  with the patch:    "NIC Link is Up 2500 Mbps Full Duplex" after
                     resume, DHCP lease and traffic work

In both runs the suspend of the detached adapter logs AMD-Vi
IO_PAGE_FAULTs from the device, because the driver cannot stop DMA
without register access. That is unchanged by this series.

Not yet confirmed on a real event: after the one real detach that
was followed by a suspend, the BARs read zero again a day later, so
either the restore on resume did not stick or the device lost them
again. Recovering a real event may need the BARs checked and restored
at runtime too.

The igb change is compile-tested only (W=1, no new warnings); I have
no igb hardware.

This series was prepared with an AI coding assistant (Claude Opus 5.5 in
Claude Code), as noted in each commit message. Over one long session I
asked it why the NIC kept dropping off the bus and then to prepare an
upstream fix. It read the kernel logs and the igc/igb/ixgbe sources,
found the missing hw_addr restore, wrote both patches and their
changelogs, and wrote the setpci + rtcwake reproducer and the script
that captured the config space quoted above. I ran the captures and the
tests on the hardware, and I have reviewed every line of the patches.

Recovering without a suspend cycle when the device is still present
is a separate change and is not part of this series.

Changes in v2:
- Restore hw_addr after pci_enable_device_mem() and pci_set_master()
  instead of before, matching igc_io_slot_reset() and
  igb_io_slot_reset(). An enable failure no longer leaves hw_addr set
  on a disabled device, and a concurrent PTP read during runtime
  resume can no longer see all-ones and clear it again (Sashiko).
- Use WRITE_ONCE() to pair with the READ_ONCE() in the register
  accessors (Sashiko).
- Re-tested igc on the I225-V with the same procedure: link up at
  2500 Mbps after resume, DHCP lease and traffic work.
- Cc Sasha Neftin.
- Not changed: Sashiko also noted that __igc_resume() still re-attaches
  the netdev if register reads keep failing during igc_reset(). That is
  existing behaviour (without this series every resume after a detach
  ends that way), so I left it for a separate change.
- v1: https://lore.kernel.org/r/20261205113710.1833153-1-fxgsell@gmail.com

François-Xavier Gsell (2):
  igc: restore hw_addr on resume after a failed register read
  igb: restore hw_addr on resume after a failed register read

 drivers/net/ethernet/intel/igb/igb_main.c | 3 +++
 drivers/net/ethernet/intel/igc/igc_main.c | 3 +++
 2 files changed, 6 insertions(+)

-- 
2.56.1

