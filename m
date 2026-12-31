Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E18A606A685
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 14:11:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=lu1nk04T;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0d0MheIn
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4D7F56060D;
	Sat,  2 Jan 2027 14:11:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QdZ3SXZV65lO; Sat,  2 Jan 2027 14:11:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 945C060616
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798899112;
	b=E+htjUNxZBL3wQWadM+SPARI0Nag1JSdcuoCBzAnMZJg0+Hxh912IybCxZT7oW3ZvJBZ
	 2DJ5OVyV4ODEQ79yx6v+jurdOuHU4KBlJQd1JqEryTtCE46OROc+grUVk8iquVvPBW4QT
	 b5qqMuWIRLPL2QXI+ytGQbsU9PoG/eO1rtO8/LSKmDd+ThQzDa67p2ssO+IFbvBqARMiP
	 mxdgpFHM5j7pbPha/TUuz2pSZd/gTdt86mBSJgPoKJlpxbEbccc0iZ5ikmK4RXDceLnI/
	 z5+tFLJQFEdrvZhahHvN+kwtHGBaUWkQFPitVYL24E19XnyxJISMspRAKJf7zdjAboQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798899112;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=RhQmiV03scsLACDdAXqniYiTMTUOfEbbJukLf7oo7JE=;
	b=bUy4xjF9WBclcrwE6XPJioBXkU2yfAt+4dvikDnwDcjJq/wOKrOM93OWEay4lNgCPTgu
	 gGjIqHyOQPU2Oysr9O7VXGEZa2Te5K2xoPwVOgz5OGX85SKJLh/XTubuQ0/fDjOuwESJb
	 UcumNvgTS1XHWjVSzstakBj0r9tUc+8uO3ZwJeAvUBuf8x2GXJ2DVrifDldl/CQNNwgb4
	 Wt5BQk2NnheAUTP19YkO24RXC8jDn7OBbqZi6Cjnzt5NFBxuLebsusEwEtSrTz8JLilch
	 kG191hHZUe5HqHYOQd7t0cP7c3bWgDYeG7d2OozyaWjBRkKsALBjZW6VR7B0E3GEWbw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798899112;
	bh=RhQmiV03scsLACDdAXqniYiTMTUOfEbbJukLf7oo7JE=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=lu1nk04THLt3Emr8aeqtXiHg8tDGO8m8GzQ7IxaGtgXI3MxmZZPAuaw0gnX2KYzCw
	 ORBWQuw3h1BDY9z2cVvCQ1/VuCWq5akC48xQjSKdMNHivtYBC17YLnz98ivzPpKNnV
	 cUh7qtjrrOsE/suFls5tDCZHdLeya1+/H28vbvLToV0Dv6getTWeKsWknM6LVTJI/U
	 og9/hTznxajiQDJuhlkwjtfRFRxBMsUVV5gbu1PCdxBE3b53k5746xSXzfH9y7i8LQ
	 hMGzmITMrC3uiDr88c8aMFVXLYui/qbEZuOMoRjN9cNWHAYoxotWnJtUztN3BZi1pR
	 eDndbKS6G6qrg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 945C060616;
	Sat,  2 Jan 2027 14:11:52 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C1E723C4
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 14:13:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A808B400C7
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 14:13:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oPhKDSX9wWfd for <intel-wired-lan@lists.osuosl.org>;
 Thu, 31 Dec 2026 14:13:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 9BF1540074
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com;
 envelope-from=omermetekaya0@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=0d0MheIn
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com
 [IPv6:2a00:1450:4864:20::32a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9BF1540074
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 14:13:16 +0000 (UTC)
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4bc37c1b6deso69617235e9.3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 06:13:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798726394; x=1799331194; darn=lists.osuosl.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=RhQmiV03scsLACDdAXqniYiTMTUOfEbbJukLf7oo7JE=;
 b=0d0MheInWJIag+EyNJWKGIR9SORaRjzYQ0Rg+cignpIK/O3IlkdkuU4Dgj/XkYmJ8Z
 +BMqyIl+skK2HcnUHSdAKv+eb0lJhwfYCSwMjv8/2BtRrfWs/XQ6YiGMM1Rvwi+1j1fX
 2j7QHYQF9o047IZNWNDw7Wpo9kVQMyCyzL2DpO8DFATeOan6hSX1fBbpBlt/DQ6a5sV+
 gNjt7BEBDBaQC/BLH7yEkyGk+iSXIwU3AWaIP3AcipjSuPxooJl5BtVk5uu5y/XL/mku
 uUfE54xA2813e3WWDwpDxOuPHsBrsQQY0FELmqkOAAyiBLdrxaZBX4m05mwDqc57M3XJ
 pTgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798726394; x=1799331194;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=RhQmiV03scsLACDdAXqniYiTMTUOfEbbJukLf7oo7JE=;
 b=ZhgPd4+GU4yI0qcf0gWf000K1ANn2NtmCxPRGjTexRgZ2CcrdITvCfbnvCwhSJz54w
 BAEQ+AqooVZQNIST2JAnERSii4eMJZ7QkiYL4R9wFwD82nXrf0HcQAA7a0ex8XZJCcSC
 93J0p3eZi6IA+f0JqGexJcfRNuzjzisP5uuphFgL3CGlqMxZCTBv968WzPQvfausQKOP
 3suvpSfvnD6ZrB2lKUg0ddgdqedJXCYc+5z5oBdzcJOOtg05h6XI9oAOALaXoMMRImKz
 1zH8N1o1+Fqc52klfPE68PNaVUb8/nyNXkuTXlh9qJzvT/15vVHKt6Vn5zdRy7dMiznO
 HI6A==
X-Forwarded-Encrypted: i=1;
 AL+hErGkkO3RmQex7a9jxlJax2alkobnNPIhUAF8AqSCq1est0FZQc57KWsrpXQLhe9hICaCQ45LaSlQnyuBKwteL8o=@lists.osuosl.org
X-Gm-Message-State: AB4q+uGbqFOZ9t1TND6K7up/BSL0IDsC+YAgd7fgMbouVLkipfef69hM
 feZZwsNqNfkR7CK2IdpXzXGS46ylZka+RUF3ZazOAJc5qOhhu5ND65Ex
X-Gm-Gg: AZFdTZd8T3WZRFTOVU13Ix4P1aqy66LHRWEr6vp7i+pL0/oRsBPsWzl1exI1co9Y0Tr
 BOXeqX4mCOiMgB+WjJovvnY38vU3o0EVTlj5edWz/Ye0P27LXFjCHk5qLJZLOhPfPG0BVHLkcru
 Yup1ogUpKYqKD4t9NX1DK2v/7d8jfBjVTHFb22B+4Qvt1ej2QXdcbyE0HuO4NkthayeikKYzxB8
 txux2HKFu24AIjXKCO8VDw79SG6YZYa6hEtpqNxqQdkxmtToNvCNTw+gmce7gFzY2zpelt4b7bC
 SmYcDhp4M2ZoRmi0QW8FtjrE1LDfalHhHX/UjWMjDFBnQL6a9RnlQBaf2VNYRRiOqMfIpb+G0KD
 dCb6/TZs9Wm2IULqTe4iTHvOCg0id48WzcIXLa+Js+UvDnW8jBnmqeFOFg5V/+Jhhs8rqHMIXbq
 n6KeSWcKeVET1U5cPSEHmgDsxnqFSoh0bL3SRwQWLG1ub1+W3zD6k0tDpgRQ+BWr61I+EJJsWoc
 A1O1NSjH3fDqpK0O/QOLVU5P60l4d8huwhevdmK/2gBKQBnk2vXqJZhRZ5pLEVCm5c3HtKNML3+
 +GJGsUr590YCgyr+4ym6cjUxU5+acLyN
X-Received: by 2002:a05:600d:82e3:b0:4bd:d38b:41fa with SMTP id
 5b1f17b1804b1-4bdd38b463dmr446211725e9.24.1798726393989; 
 Thu, 31 Dec 2026 06:13:13 -0800 (PST)
Received: from metepc ([2a02:6ea0:da08:3030::14])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efe6eb15bbsm70405369f8f.42.2026.12.31.06.13.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 06:13:12 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Avinash Dayanand <avinash.dayanand@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 Ashish Shah <ashish.n.shah@intel.com>
Subject: [PATCH iwl-net v2 0/3] i40e: validate queue requests from VFs
Date: Thu, 31 Dec 2026 17:10:05 +0300
Message-ID: <20261231141228.366722-2-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 02 Jan 2027 14:11:45 +0000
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
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An untrusted VF can make the PF touch queues that belong to other VSIs.
Patch 1 keeps a rejected ADq request from changing the VF state, patch 2
limits queue enable and disable requests to the queues the VF owns, and
patch 3 rejects a configuration with more queue pairs than the VF has.

The handlers still do not take a lock against a concurrent VF reset. That
is older than this series and also affects the LAN VSI, so it is not
addressed here.

Compile tested only, do not have the hardware.

Changes in v2:
- New patch 1, patch 2 reworked after the Sashiko review
v1: https://lore.kernel.org/netdev/20261229180318.585680-1-omermetekaya0@gmail.com/

  i40e: validate the whole ADq request before changing VF state
  i40e: only enable and disable queues owned by the VF
  i40e: check the number of queue pairs a VF configures

