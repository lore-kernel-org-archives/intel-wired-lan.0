Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AA31606A683
	for <intel-wired-lan@archiver.kernel.org>; Fri,  1 Jan 2027 03:25:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=gW1Z9DA5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fhc1thXW
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CA8D080B83;
	Fri,  1 Jan 2027 03:25:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l6H4-rG266s8; Fri,  1 Jan 2027 03:25:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 34A4C80B91
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798773947;
	b=D0lMxHzR28lINn/J4Zycpvuw94kB27hj+NLcSfY9NYG6BlD8qh9tP+F9IRIyfBLi1nlw
	 ZwprH7QZq3z5kLjt7d9sWUpN01pzDXm3M1J0TDGM0yP5ZAHT7gMHDZZE7vFXRsk6qvBNd
	 YmoOMZNlh/Ad8p5UqR+236x3Qyvneaex4j6sIefrA9mJn4MTo99BckltyTZOaKBoOQjhi
	 6b7QY3gDzPDptBOnP5rx6YetnhgnG0fOjXogYz1E593Zi6uZLEzEGXewiSu+xSsxaIi7X
	 AQhD7Ljx36YhazEtIoOjlVxZuUI4ym9ahMtD5c5JPEFMSf1d9cH/AmcHHj8oU9skpMg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798773947;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=U5fDRJlOdKYcGZEn7txpNL14L7KsVSgUxfijA/VimVk=;
	b=cSoDNNnsoZ6jtLnYuwkMLOKye+6g40uZuLEzZMx/jHZKIi3LSI7X4SbaT570CHKU5d2V
	 M3O7jgJIAixGjUBuE9scpLaXDRP8CUt8sjU2W/QfZxSYnTbnIV0EtuK9RxZi2/vHNS2PA
	 c44Vg1SKuR9KxIkKMkHUtTC3cTuRRpNv1uq8I50pfKZ5JOstZXUNLLw6wxZdmrI3hY3sA
	 kzcXN7dFvWkNPmOg7ngNblQ37X+P7TTuZ4wfLQeYVHEtBhfatmMpVUb9Ap1vqPr6s/tqQ
	 B19Q7yx85GfhgQK5a8DzmfOq2eqIIsC5JwmsPe2d0g7A6zEhsPxZIC7aoIlAM1zboHg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fhc1thXW;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798773947;
	bh=U5fDRJlOdKYcGZEn7txpNL14L7KsVSgUxfijA/VimVk=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=gW1Z9DA5gETlJGV8uw7XTPsk3+xQiiqR7DYdxpdEEpqOJMmhkhOPw6JJJMnVSOVXJ
	 r2NwTPnm5zy6Uqxohm+c0md4VEl2W7FvKORiUM3ot13jmqET5FSTAm8VOrktJHBVxV
	 I/3/5p1HeDkEbls9Wvpls1bEom7Ml5bwCA99wayt0MuepXlc90Laz6dDGny/s0fIQR
	 GyEOiff4TgB/f25CWvqi2IEFaQIxhKLbz8ozIyEsgPjYoo7+7tZiBAvVeajom3CdJr
	 aLZzs3RIUiGic4tQOAuVJuP8G9yAx9acO1StrKHZ7rpkmdr5nRzEzJgxBh+G4xUw2i
	 AmV/+5b09H7kA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 34A4C80B91;
	Fri,  1 Jan 2027 03:25:47 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D49F376B
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 03:25:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C5EE780B91
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 03:25:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6kqeHhZxPnpy for <intel-wired-lan@lists.osuosl.org>;
 Fri,  1 Jan 2027 03:25:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1D7CF80B83
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::122e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::122e; helo=mail-dl1-x122e.google.com;
 envelope-from=kerneljasonxing@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=Fhc1thXW
Received: from mail-dl1-x122e.google.com (mail-dl1-x122e.google.com
 [IPv6:2607:f8b0:4864:20::122e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1D7CF80B83
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 03:25:43 +0000 (UTC)
Received: by mail-dl1-x122e.google.com with SMTP id
 a92af1059eb24-1b546061d58so4547322c88.1
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 19:25:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798773943; x=1799378743; darn=lists.osuosl.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=U5fDRJlOdKYcGZEn7txpNL14L7KsVSgUxfijA/VimVk=;
 b=Fhc1thXWYRXIz/yuEgN+DlssK3UJZa26s9ufQNhDShjQMrqXKOeLvOjnrF7J2U5bJZ
 dzTmW5jdPC11/c1X3HRYBNNySxg4cmjKwhu57fg/wZSfRdlMt+hkLCTJc4dPq7vYx6l0
 ZVrJ7y0RbMbhoXul1rnT023+3KdB9z4yS0V5jBhkawx/DkEUD4YtpwADXqUTHiqODHnx
 HJ9FbBdEDyNwqGNl7q/Xr/exm7U5y/x5iDTRMGCT3pgHwNI/8HnIcFq9w4a440dPUVbB
 xyvltWui7j3BnTK/SiKSPy4NKOPQOWQ0FFWRY4hxsDbQ7dd9ksi7Gh5giSLQkiEmYP9l
 2gtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798773943; x=1799378743;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U5fDRJlOdKYcGZEn7txpNL14L7KsVSgUxfijA/VimVk=;
 b=XtnjUNRjwZD2A72k3XCWbISoVWf73LP6IeVRD8w6I3w2hfiIjxDJvHfgRrT+8i7Nk/
 gHLwUaj+FUU+iwl4Z9+SWQafxGh1PMFI+Zyx1Ep/SqJXgOh9lOLEOegA/rlf35zdHxf1
 xA04IwpJSAW83jkhb1GPg2wCG6JzWM4/wMNvu1SRZhy873pSJq/ypoMTIV81vP2XLmcL
 hLi23q1w6c6duoNDxfbG0Ii6N9/qRGHDdb/D1UgMTWjeW2zx8/d/MvGz4dPgnB8E5nrK
 70RELtpx1M7cMpVSFfvK7j6+yVAnAAvHcj2RZBK1rlROBjOpzVvYRUH3uWaZIZ8ntJv9
 ZI9g==
X-Forwarded-Encrypted: i=1;
 AL+hErEWbsJ6gZ3FOcMdkAWWIeamttnNXGCF8h0PJ4LpjK7ObR/VJuMgOsizoYp6UiDjhWO1zqUEv6iE7nXpF/1SFBo=@lists.osuosl.org
X-Gm-Message-State: AB4q+uHVmThP2hLT4mNsUwEqYfNqvaviRzWpj+K6V0K8pSkOzprHQLog
 s1OGEY8YifDaeRGElFL1+3M2bXvp+rZEbusuq/f71hWil9QlHSLlKwn/
X-Gm-Gg: AZFdTZeTOAW0YNF09X+g6nOs1fLs1o5vHaZ93h8n4/5mz7Kt98MiISUM6O/w0DYlGG7
 2rDX8a2qkdR7FXCtaXhTz9VGQtFQYBfpSX8aXC3YQuhV2N1KtP7DXpUwles7xusOEgDDsP49Eoe
 jijCa0rZvH7RyGayozYmbkIpSvK1r9u+rf+xbW/m4AGUGGuC2E9Rzo08A7QfXUKAdU7EPAz1TBi
 U0fcWrTGzGoTpuNukNHHewygYEb36ARAQhe3DQCc5jhhKP67Q+AwbqD/Re9jD8VV2LgwIdmTlZx
 TDwbbhCVsjIIujonPLb1poLkwg78Z1tZe6/VRsT7d4YxGTubNsvBquSfdDvoKQaM0JR4H8vW/eX
 SLl733Urm3lRI2YhPftuiSPFomAI6y4GVaPaCQPdQh8W3RCgR8p1dlpXrVU2F70GfiuSEWHBrYp
 vXIWBz48VizArY1zTfmxQhOmw8bQytDHOlkMyrmDtaXEqcpjwRKC6bWRnKVetTtJBkxBszhBUvq
 9Kp06M6ROUF16LEukGtNRoT4ahX3Lm61sXe2O33mIDkaaSTqSfC88aivBAzLoFAeDb5YH7EM0Hg
 9OMgxnTOy0hcZoT9o2tTTPvrMtsn1Ht02Qtu7VIARICR08dBbw9bmkAcGYgWcTnOx2R0POCtVIa
 APByya+kM+1kIGXYPEq5CmQEB1jV1ddW9fHpQ/ZY88Pkkfon9ynsfIY5SBsx0fBCXhF/vYScsPK
 K+8ERS8dnJHDkTLJEdAxat
X-Received: by 2002:a05:701a:6990:20b0:1b6:21e8:bb7 with SMTP id
 a92af1059eb24-1c9b93e26f0mr31026365c88.26.1798773942737; 
 Thu, 31 Dec 2026 19:25:42 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15e18dd03sm115605096c88.5.2026.12.31.19.25.38
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 31 Dec 2026 19:25:42 -0800 (PST)
From: Jason Xing <kerneljasonxing@gmail.com>
To: willemb@google.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 andrew+netdev@lunn.ch, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, jacob.e.keller@intel.com,
 aleksander.lobakin@intel.com, maciej.fijalkowski@intel.com,
 dima.ruinskiy@intel.com, kuniyu@google.com, richardcochran@gmail.com,
 gerhard@engleder-embedded.com
Cc: netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
 Jason Xing <kerneljasonxing@gmail.com>
Subject: [PATCH net 0/4] net: convert dual-timer RX hwtstamps in NAPI
Date: Fri,  1 Jan 2027 11:24:27 +0800
Message-ID: <20270101032431.31469-1-kerneljasonxing@gmail.com>
X-Mailer: git-send-email 2.50.1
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series of bugs were found by reading through the netdev_data when
trying to cover this case in BPF Timestamping 2.0. So the ultimate goal
here is not only to fix bugs but also simplify the logic around struct
skb_shared_hwtstamps in the extremely limited space of skb fields.

Commit 97dc7cd92ac6 ("ptp: Support late timestamp determination") added
void *netdev_data to struct skb_shared_hwtstamps and ndo_get_tstamp() so
dual-timer NIC drivers (tsnep and igc) could defer RX hardware timestamp
conversion until recvmsg() in __sock_recv_timestamp().

Carrying a raw driver buffer pointer up to the socket layer causes
Use-After-Free bugs and kernel pointer leaks as patch 2/3 illustrate.

- Patch 1 adds u32 hwcycles in skb_shared_info.
- Patch 2 converts tsnep driver to populate hwtstamp and hwcycles in NAPI.
- Patch 3 converts igc driver populate hwtstamp and hwcycles in NAPI.
- Patch 4 removes netdev_data, ndo_get_tstamp(), and get_timestamp().

Note for stable: Patches 1, 2, and 4 are needed together for v5.19+
stable trees (e.g. 6.1.y and 6.6.y, where only tsnep uses netdev_data),
while all 4 patches are needed for v6.8+ stable trees (e.g. 6.12.y and
6.18.y).

Jason Xing (4):
  net: store RX hardware cycle timestamps in skb_shared_info
  tsnep: convert RX hardware timestamps in NAPI instead of netdev_data
  igc: convert RX hardware timestamps in NAPI to fix UAF and pointer
    leaks
  net: clear netdev_data and ndo_get_tstamp()

 drivers/net/ethernet/engleder/tsnep_main.c | 23 ++-------
 drivers/net/ethernet/intel/igc/igc_main.c  | 42 ++++++-----------
 include/linux/netdevice.h                  | 21 ---------
 include/linux/skbuff.h                     | 21 ++++++---
 net/socket.c                               | 55 +++++++---------------
 5 files changed, 50 insertions(+), 112 deletions(-)

-- 
2.43.7

