Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACEAB606A31A
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 22:08:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=BIK5yWBn;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N3bEkN7U
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 86FB540430;
	Tue, 22 Dec 2026 22:08:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9KA7ZWUofVW3; Tue, 22 Dec 2026 22:08:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B1F8A404C8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797977308;
	b=tHGRZG0nzoSM2oME/sU921bF5qdt7hS8Zjt0kCWifPbEK7hH47dSNukq58xiT6JDlGxA
	 BFop+KG9RcFGwk3lpzT9cE+Ut+yNbeslKh3IpSv/Fccy8s+XhjMrtU7Hjo0+Re4EoFs2h
	 GI+U4RgdEPumgi7Oqp8UimHap6ZFsnNdON9WaPs7/1Pd3mMckQc5bHVbdh5mATYBFtNRd
	 00/aDkLQiqpxgZHIIIYnfoYZ+2S9msqb5Lr52rC9irPjPcaoSEemSfUM1dTKkyLgjdVli
	 pgkfwkqOLfzjMSgCq750CYlTTYh0+1rTpFiWOYBQUqrC377lZK3sGWSYALyAiwsxeRg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797977308;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Mq379IocqA3pZDWjO/Tu8zrPT2DSkv0NoeAik+I1Tbs=;
	b=HClZ+SYkcCFUiTLqKU4ybcH/Fi8rKi8p8dh2eZFRFUXElNaVMr9a2i/HywYA+0hNvcow
	 tcsPkfaVcAeki7HjTOzZGLFNvcu4qc/jUo2xGUM1wJIrHRB6zqBIy5WznO8hLU3I+STI7
	 8FJOwfUF5As9WrlJdFY22bbTnTXbKehYJS9STVFPAJsnvniJCrzMMfI3trpyNJae+LjeX
	 AnlAabwg3+tsQpOQy+VSigkY2FS+B+8p4Mhjb/Tn1oVOMFFHgArTtUFH6/bKztYRcjckV
	 aT4SyPOwGEzpHGGTOR9zXLn13FuhGyTTtxOxdxc7p6VXFOVRzG2qakz2ax6M2MrzanQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797977308;
	bh=Mq379IocqA3pZDWjO/Tu8zrPT2DSkv0NoeAik+I1Tbs=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=BIK5yWBnZKVUVF+zCgE/bJzDQyt6t2jiatQCFxhea98rgQhwgLGtqX/gt7LSFyEFM
	 98VlBITi18r3t7f5g9lZEB9p3bmzn0vX5xHbCz9A0A/M7NAfrFXGmM2SHZhkmZ77LM
	 zr8q92/mbB6TopFCQlLQ6FvbsFvIQ++rL6IUXjoWdRihvehLYqJ8blPaYjbbQl92/M
	 nj4tldHeb/Bvydle/MZDFQGNjX0LEkKTvQNlIQ1WszrzFGyA39e30F0w72zbu5o/3H
	 q4YI5RkojZYtN4SI/efs7omh6wnriUZ3M1/hqYKP6CFNJFWa5vCQmSgiAW2K8LRh6w
	 3mnSiKFuzsFWQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B1F8A404C8;
	Tue, 22 Dec 2026 22:08:28 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1C0063F0
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 22:08:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0E27960A46
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 22:08:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2jt_pvT0-CzW for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 22:08:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F27BE60601
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::112a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::112a; helo=mail-yw1-x112a.google.com;
 envelope-from=jameswidner2@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=N3bEkN7U
Received: from mail-yw1-x112a.google.com (mail-yw1-x112a.google.com
 [IPv6:2607:f8b0:4864:20::112a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id F27BE60601
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 22:08:24 +0000 (UTC)
Received: by mail-yw1-x112a.google.com with SMTP id
 00721157ae682-8b9217a01f6so7164677b3.0
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 14:08:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797977302; x=1798582102; darn=lists.osuosl.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Mq379IocqA3pZDWjO/Tu8zrPT2DSkv0NoeAik+I1Tbs=;
 b=N3bEkN7Uglh3MpDLiMIwpuZEScsbQdMTTWKv6xQ4v2Xm1cb7focYPVDu6OEHfEMpzU
 EiEty42h0u4G4rDRds8ksLjFWYMjrG360OsoV601yXRKsFew/gPcZr24sl+wPqziI0Y1
 /OkQqr9Dm3tn0N1w2tKjQXFWaQz9JIq+NT9gxBKHtYXgNzWL55fgcJ01kX9nVbNxMUyj
 vjg4/JGsym1BgBFoFESlQO4dp3Qj9qDeW6Rdx2UZnowhlaRbr4+aU6sbLV2pIvylFRNt
 Yz7HllWZHqKazCGX1jIfbTEKbCavk2+iZEjrpG3cwTgQMh7dhZfuLyqdXvBYdb/wdX0d
 V96g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797977302; x=1798582102;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Mq379IocqA3pZDWjO/Tu8zrPT2DSkv0NoeAik+I1Tbs=;
 b=pLB4LbPRZlUL4AynSKkem5Rw600xozWeLlMd743Ez4diO/Mih6BzFcAczLSSuGNTpg
 tGbcR2s+ShckIfHlOtvkhfcuJjeG0dVVERx5Eriy4RGCMCgZXhol2WpdMZh+aOt0l8OC
 UEQhhYSugTRiL8ikarIxrpPST3cKbE5M3UVTb1+Kd3FQjHjzHyUhdhDF1345weoE21NV
 g5+hGcAUOXA5hZb/TN38w4/0M76M56KfnvOVs3X1mV1Lwxj7to/MtCVgJTJWaPCIbrO/
 Ud92rrr+U5udM56+IthtRZKipUK6iCaVb90RAp8wi3J7Gj/7t7eSz9HlzgE9UJg19tBk
 IgRA==
X-Forwarded-Encrypted: i=1;
 AL+hErExeiMZGJ1WMZi8EDCB3nSZSeb45UvUZYfXXfSaAa4+ZbNrQWbNA3KwZdrizuiuB0A2nmk9aYt4GftZAv2RRHw=@lists.osuosl.org
X-Gm-Message-State: AB4q+uEzOwW++GQfs+5czjXr2ZVewAPj+iLET933XQKQYldVoZ5tREBw
 3xLITQfx7Nd7+ItnETvtspTrEBStsyLLYAOhHJ77JwjDLn1PcE3lGfCC
X-Gm-Gg: AZFdTZeXelvfdwK8gDRlPL6lk/wZWm8CDZatHo9t4DrUPxzb9F4OZKd+5uPhYCVX8co
 EW/sbm91RJaDCzApnLVWwwiQDlbT+Mnvx4NxIutCxaDUR32rZTSuabyg8viD0j6/ltalsy4+E34
 vz67DY0E83Uop9J4h4NYtA75KWMcaIMs1lo0lo30kvKSXCoiOlvG3oVSA0nCaEdsehaYMG46Lqm
 Orb3QFedmyRABT/uvdUP/VcXLWxFJKhK81SZz/NiRSH0Q4LjNyHEd6C2ceyfKEugNGfdIcw525h
 U+RGZBB+3icCdHEfVAxbMWa/fptkpABU0L8yJm/GL1ginBWJZ6UyauFLEzM5rfBDtdwPtHc/Pzv
 HLyVczjb8cGvoQaotC5Kfr9gyPYGHwT3UHpFkm9lY95amB/S7FxyMHcJKrRZ4858+n+JeFfmtPK
 wYPGopDjwohYWDypyUxhyz1foUs50YRdt9l/PPRqZKdUNS4Nv8QI9T/jhDFDQAX+r9p6tEmSig8
 NDB05uFPwC2nhjU/JIzIRPXxhGPjPsu9CfboNCnOcT+NcKvIuAFIbt5sz66P6XZ1DQdHRwavTbV
 wbaFQ+FWUVQfLBVOcyufATA6DMIES2QHDWRBHNSxnQchsUxYzsBxhtsAS2MpRMWCf+oTvKEo50E
 OwE8g/A==
X-Received: by 2002:a05:690c:c4e9:b0:8b8:ee63:5894 with SMTP id
 00721157ae682-8b919308621mr12466167b3.64.1797977301552; 
 Tue, 22 Dec 2026 14:08:21 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32]) by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b8eca28c3fsm47010007b3.39.2026.12.22.14.08.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 14:08:21 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>,
 Jedrzej Jagielski <jedrzej.jagielski@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Jesse Brandeburg <jbrandeb@kernel.org>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
Subject: [PATCH iwl-net v3 0/2] i40e: DCB state and return value when a DCB
 change fails
Date: Tue, 22 Dec 2026 22:08:18 +0000
Message-ID: <20261222220820.1792330-1-jameswidner2@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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

i40e_hw_dcb_config() changes driver state before it knows that the
firmware accepted a DCB change, and it loses the error when a later
command fails.

Patch 1 is v3 of "i40e: restore DCB state when port Tx suspend
fails". It now does what Arkadiusz Kubalewski suggested in his review
of v2: the flag changes only after a successful suspend.

Patch 2 is new. It fixes the later failures in the same function that
he pointed out in that review: "Modify Port ETS" and "DCB Updated".

Tested on an X710-T4L (NVM 9.53, firmware 9.153) passed through to a
KVM guest, link at 1 Gbps, firmware LLDP disabled:

  - changes between one and two traffic classes work with the series;
  - when the firmware rejects "Modify Port ETS" (EINVAL), the unpatched
    driver reports the rejected configuration as the current one. With
    the series it reports the old one. One boot per kernel, 4 of 4
    requests in each.

In these runs "Suspend Port Tx" and "DCB Updated" did not fail. Those
failures are tested with KUnit and a stubbed admin queue only.

Each patch names the AI tools that helped. I reviewed both patches and
take responsibility for them.

v2: https://lore.kernel.org/all/CANY+HFeOn9f3ihaC2PZJX8ycvBWOSU17ENH77=fM2DqNvp+0pA@mail.gmail.com/
v1: https://lore.kernel.org/all/20261221030835.2626358-2-jameswidner2@gmail.com/

James Widner (2):
  i40e: leave DCB state unchanged when port Tx suspend fails
  i40e: return the error when a DCB change fails after port Tx suspend

 drivers/net/ethernet/intel/i40e/i40e_main.c | 39 +++++++++++++++++----
 1 file changed, 32 insertions(+), 7 deletions(-)


base-commit: 9287b6bb221d039c444faf4176187fcbf09e8bf8
-- 
2.43.0

