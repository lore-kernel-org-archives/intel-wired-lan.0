Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 742A3606A32C
	for <intel-wired-lan@archiver.kernel.org>; Wed,  2 Dec 2026 23:02:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=I/W7r87U;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=UJkgA/UM
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4514150871;
	Wed,  2 Dec 2026 23:02:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mp6VMup30TOT; Wed,  2 Dec 2026 23:02:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9A7B850872
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796252528;
	b=XNG8caPPdliIigySDzXYI2KMhC3PjWw0uWJjpvNODGk5y2YwoGaYYxqHCJAGSkEenvIb
	 jAzQ61QgVz6iU+5GyMpw/yl1odvaZswTTOWgUIz+QR0sjmHmjfeOA0YsJFOZmurwgN30c
	 FZylRnAQmrNS7AC4wb0RzKqs+CZXwhbEytocwqWhLt5oEMb2SzGmhU4F+dofwqQ1x8oN5
	 KJpoZj+CvGZCwTOcxV2NreNiWv4vCpbqqmDNvSZrZDcQ19Pngq1tmRQ4DasjJcD38ElfT
	 4Mv8Yqt5GDW498eAHGlESQUgWZcyfKmo3NVCfe6RUgTDa/Sn8TLk8cTWikP/dZdlVZw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796252528;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=FMUd/RCo+zL3G+Kb5CiGUDeViPqp3t7Cd7qcpPZhoA0=;
	b=D2FbJzMokMJ3bLY7qkTLUkNbMzQCSupjp3MCEimUHQiMl7Ha7wGI2xGbOuwAw22qB2Et
	 PoRgJY8Qf7w3hRuDOYXCp92EVfV7g2XIumvCMSvGyqNsPjSkDxg0nHxwMl/IzWFBQKT5z
	 nwMbJFDWSupYPwMSL04mjgNEIYxY5FdHM8YrYfhbW6mFQv0z+RHgVNG3UDJoNt66xy8Py
	 CK3eCl93Jw92DI1qWseJjWsH48z2Y5hfalG1Yj+Rh4P+N2TLv5hGZ8jKce0D9m9u5LymG
	 myXU9Hmh95kvI4+Ku1jXgNNHDSg/G1Z+98gDMGrUIxo5KDXZiBd99Qs31iDYIEA8e2A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796252528;
	bh=FMUd/RCo+zL3G+Kb5CiGUDeViPqp3t7Cd7qcpPZhoA0=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=I/W7r87UJYBVBr0d+MCaH534ZfTMxuvgasYDMCswCredB2bpt1pkc7Gdwkv7vY0+S
	 Ly5B0GkuEaiMyusE9UuXf4EiYDzMz6axnlekpH02sKSrzx0siEhMJjkGQ7QY3AEmio
	 EtkDhXTZ4AN7xopVzuHlCD8QUAP82bwwk8Z+5eeMR32uKWlp51A0X4fgE2hwrhboLm
	 vb2GgNbIATgL9D30z1gE0o5r/ZBgOeZYFm8qNUrVeoUQUNEyZoHC4Ej+Bsmr8BdOEM
	 h+Abd6vgzCHMNzjnc/LyMSw/Ivac4LFb/IQSl7dQuNJGI6eSZOGt+91LVm7++OFVe8
	 sJNAyBTN0MoTw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9A7B850872;
	Wed,  2 Dec 2026 23:02:08 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id ABC4839B
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 23:02:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9D82E401D2
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 23:02:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lT2BAwY1BUNm for <intel-wired-lan@lists.osuosl.org>;
 Wed,  2 Dec 2026 23:02:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A28A9400BB
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::336; helo=mail-ot1-x336.google.com;
 envelope-from=fred@cloudflare.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=cloudflare.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=cloudflare.com header.i=@cloudflare.com
 header.a=rsa-sha256 header.s=google09082023 header.b=UJkgA/UM
Received: from mail-ot1-x336.google.com (mail-ot1-x336.google.com
 [IPv6:2607:f8b0:4864:20::336])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A28A9400BB
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 23:02:06 +0000 (UTC)
Received: by mail-ot1-x336.google.com with SMTP id
 46e09a7af769-8479f46ecd8so5524079a34.0
 for <intel-wired-lan@lists.osuosl.org>; Wed, 02 Dec 2026 15:02:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloudflare.com; s=google09082023; t=1796252525; x=1796857325;
 darn=lists.osuosl.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=FMUd/RCo+zL3G+Kb5CiGUDeViPqp3t7Cd7qcpPZhoA0=;
 b=UJkgA/UM9AlkLyYDfjhfQgvYt3mLKm7xPpVtF7frotE9CXRKYIh8zz4RCjeEiwTTad
 ZeAZ0fVDHPoXZj+OpR/QNWKm1Mjyl48GI1pFLkoAa8GtGb5QOCDwytQa8oHWhfm80mIt
 Wd1Gn5DEqcvVuuf7bGDJUTYz/OjxjBzKpqXPoVFSxqRcKywFvRf8tXakc0jy9rAnoY+b
 MOG+4CksKuK+Yr5K/uB/X9vygF9lAvd8//vWWNJiyfWkEXk583NwjITgNcqN3LLLapPb
 gHt8eXEFPirkesqAPJqrfIE3dVXqjzB6EhOBk63DlF1Plvjt4bNvXphp4EhUsK3YIsxl
 noHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796252525; x=1796857325;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=FMUd/RCo+zL3G+Kb5CiGUDeViPqp3t7Cd7qcpPZhoA0=;
 b=ySN6G+YFklWz6V6Ptl7rC/57NqPzIi/irwyJt5vVl2V+6CZI++1Av4pNd26ZBN6yuJ
 n7KbIPkAOy7bX/6AsOrudGPRROsJwpM4C2SFHikZoPpfASDA/dJCg2js30L8hYFEToul
 Yn+2LIdUAZPU3oNBoHFAKzt77a7vgxo7DZeGGvriapCIml80vwRAHO+T4H5Lz2Y6BunG
 /+Y0W7wonD6EusQfHIZvJ2DzpnORykzzSyroKjuc+v+I0xQ55IkI7RGtIylbMGEGNAwV
 ZCMrGb05ru7rBfhs7BAErmDRrJjxeToQb37ShiXYYKFAB6lKLT4vWgxBPV0Dc+C0ktVO
 0DVQ==
X-Gm-Message-State: APuU4Z87PEIKnPPWtorCw5a6F+KFHgCcvCQN4DuwYZbmNs2CmfJYR2km
 T/UKfWb8ba1nxDa6ACGdZAaxp9dKDfFyPhF9fYVkVDES/aU+GP04safzJ2ukJUAuEbIUhVCNnGM
 dYn7X5Msrgw==
X-Gm-Gg: AZFdTZdSmP3ze6CREkbmdl1lWnwqcR0Nm2UqKksr+wPA0KjVUJeHN/BI5ofy0/d35xj
 FwOL3r4wjrQOC01JWM2+UBtrBQL0QTE7WXhcQui+MLmMIAZXgPg7VZX3JKyKqSll70jPZ337NFH
 XbnbAXY2cuT1sf+ll1elHH/4FMmUV2BsFuMMCGvRReT2L+Mjoub507vPOGheHn4jfzzD2iMd+kP
 3uuB8MCSsOjLfVFx8FB6p+MY6aBssP5jq191pnu+UI2XZSVavq4ZdKfSHVuMgY6iOvXz+9U7G07
 T40W2U9IBzHLnfn/FJUgcPhYBjo3pmDb8EGktJ0Gk3Fs4shuH20U6Lrj10QY3DqMXdZVBlIWMVZ
 lPPc6EOVOGJomS02WvAjdbJR/YyEjYJ0O53RqpAY4In4pOxBSG3Knb/Mt5LXAdMtCHCKypoxD/L
 xo/Zpeg1Vr8GP0vjDLkyoU5xlD/yTj9BISyRU33G329xNlO9iHi+jlYDHmNDikkUmTpEBpbZ8Hn
 gXo8heBkV5veqX1ve0YNJkuufR/UfsumURrz9GblBFunTH/ZB1/DXrgtfLWEnfj1VYoHD/wg6o2
 dx73yDE3RNAwbnVG
X-Received: by 2002:a05:6830:4c0b:b0:862:b2c2:9abb with SMTP id
 46e09a7af769-863157a6e65mr41843660a34.15.1796252525187; 
 Wed, 02 Dec 2026 15:02:05 -0800 (PST)
Received: from [127.0.1.1] ([2a09:bac6:947f:1cd2::2df:b8])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863c11a7b3esm8409370a34.13.2026.12.02.15.02.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 15:02:03 -0800 (PST)
From: Frederick Lawler <fred@cloudflare.com>
Date: Wed, 02 Dec 2026 17:01:46 -0600
Subject: [PATCH net] ice: Fix page fault on XDP_PASS skb allocation failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-ice-xdp-fix-upstream-v1-1-31a1d5d26e87@cloudflare.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2MSwqAMAwFryJZG7DFD3gVcWHbqFlYS6tSKN7d4
 GZgGN4rkCgyJRirApEeTnx6EVVXYPfFb4TsxEE3ulcCZEuYXcCVM94hXZGWA62yujNN1w7GgUx
 DJOn/7QSeLpjf9wPlTRz8awAAAA==
X-Change-ID: 20261202-ice-xdp-fix-upstream-c1c25b0547bd
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Alexander Lobakin <aleksander.lobakin@intel.com>, 
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Jesper Dangaard Brouer <hawk@kernel.org>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Stanislav Fomichev <sdf@fomichev.me>, 
 Michal Kubiak <michal.kubiak@intel.com>, 
 Jacob Keller <jacob.e.keller@intel.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 bpf@vger.kernel.org, kernel-team@cloudflare.com, stable@vger.kernel.org, 
 Frederick Lawler <fred@cloudflare.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3106; i=fred@cloudflare.com;
 h=from:subject:message-id; bh=fSQ6mfWMWoTnPAwLrrhfloCu4Zvfiwo8McND+fqM5k4=;
 b=owEBbQKS/ZANAwAKAasltHYDktNtAcsmYgBrEKNp6BsIBjW5fwXTFH8Nq5d99W4mVvORSyfmV
 ikbL8KRvG+JAjMEAAEKAB0WIQTLNBqMVmu1PHvjOe2rJbR2A5LTbQUCaxCjaQAKCRCrJbR2A5LT
 bRF4D/0W5NDcIrOot6DsUvZvHEW7H+6tdR5ZDuzEmm1K2dR/02+2NueAahHK8hVSkDOfIXqHA9H
 mFW++E52tMbSIETR6tpm/3VUdiMq1VGt6fBJIoBbghtLu4lYY53H3KiyP9xN/XFrH60WSYEOT7c
 tNN6vVSJQqfvFSYAu79XIMD4dVUujfpe+xUARN6zxF2F86gc4GO0GIfztp5wi+ZRsJooO5CMetU
 ZjelBwCxV6ggKfvH3gyz8vUO/YoPaH5vz6HWkbGQ3ED+8LkmfIRd+YSAR5a+Z+hmMOD2vrnoi5q
 aJy3aCXgXSu/QIQOnZG4Gg1oFe0J4frSNT7M/OKrvwA8y8tNHU/dIdGve54WuG5bo706r7WOwY6
 WWZ7GF4W9UhaHqiaQoWpGZVw8jJzwEkFEJeLOjIGadImMY3dxRaUoXj+wCOKU2xnESUftuGkhA4
 eZ65r8e3dxL8r/lZJQf+So7yNzUXwWSEvBUuMLU+VfXBjP5nf67ELJM7AgvBdcDkOa+8XOUe1Q8
 t57VJbBlzlSLl+hWrtvqPzsU5etg3XXw2WrpkoZ+mf7fqu2GAZ2YeiASAbyuaXhIkEn+4GRNiU/
 s9wphV5UnoLWyKO/u6U0GO21W8k4el4kTtK55J+mbDsubyvU9Ci16SDzK+JjetlZiQ9FeDmMwVC
 fZ7jke9mkT1wiig==
X-Developer-Key: i=fred@cloudflare.com; a=openpgp;
 fpr=CB341A8C566BB53C7BE339EDAB25B4760392D36D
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In the XDP_PASS receive path, xdp_build_skb_from_buff() can return
NULL when it cannot allocate an skb head. ICE currently clears
xdp->data before checking for that failure, then passes the buffer to
libeth_xdp_return_buff_slow(). The return helper needs xdp->data to
find and recycle the page-pool buffer, so the NULL pointer can cause
a page fault instead.

Leave xdp->data intact on the failure path so the helper can recycle
the buffer; it clears the pointer afterward. On success, clear the
pointer only after the skb has taken ownership of the buffer.

Observed on a real machine. Patch not yet tested on a real machine.

BUG: unable to handle page fault for address: ffc0e085fa000010
PGD 0
Oops: Oops: 0000 [#1] SMP NOPTI
RIP: 0010:libeth_xdp_return_buff_slow+0x33/0x50 [libeth_xdp]
Code: 53 48 89 fb f6 47 34 01 74 16 8b 47 30 48 8b 57 18 31 f6 48 8d bc 02 c0 fe ff ff e8 d7 fd ff ff 48 8b 3b e8 bf ed ff ff 31 d2 <48> 8b 78 10 48 89 c6 e8 61 fd ff ff 31 c0 48 89 03 5b e9 a1 3e 5b
RSP: 0018:ff80ef514ccb7ba0 EFLAGS: 00010246
RAX: ffc0e085fa000000 RBX: ff80ef514ccb7c20 RCX: 0000000000000000
RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000080000000
RBP: ff80ef514ccb7ca0 R08: 0000000000000246 R09: 0000000000000000
R10: ffbe1c5fb6497e01 R11: 0000000000000003 R12: ff4ef6240d34a6a0
R13: 0000000000000000 R14: ff4ef62bd9abe400 R15: 0000000000000536
FS:  0000000000000000(0000) GS:ff4ef629f203f000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: ffc0e085fa000010 CR3: 00000034082dd004 CR4: 0000000000771ef0
PKRU: 55555554
Call Trace:
 <TASK>
 ice_napi_poll+0xd6f/0xf10 [ice]
 __napi_poll+0xbf/0x200
 bpf_trampoline_6442499332+0x79/0x123
 __napi_poll+0x5/0x200
 net_rx_action+0x325/0x7c0
 handle_softirqs+0xd3/0x270
 run_ksoftirqd+0x25/0x30
 smpboot_thread_fn+0xf3/0x220
 kthread+0xfd/0x240
 ret_from_fork+0x12e/0x190
 ret_from_fork_asm+0x1a/0x30
 </TASK>

Fixes: 93f53db9f9dc ("ice: switch to Page Pool")
Cc: stable@vger.kernel.org # 6.18+
Signed-off-by: Frederick Lawler <fred@cloudflare.com>
---
 drivers/net/ethernet/intel/ice/ice_txrx.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_txrx.c b/drivers/net/ethernet/intel/ice/ice_txrx.c
index 35a480a1e172..a4b7d772e21e 100644
--- a/drivers/net/ethernet/intel/ice/ice_txrx.c
+++ b/drivers/net/ethernet/intel/ice/ice_txrx.c
@@ -1041,7 +1041,6 @@ static int ice_clean_rx_irq(struct ice_rx_ring *rx_ring, int budget)
 
 construct_skb:
 		skb = xdp_build_skb_from_buff(&xdp->base);
-		xdp->data = NULL;
 
 		/* exit if we failed to retrieve a buffer */
 		if (!skb) {
@@ -1050,6 +1049,8 @@ static int ice_clean_rx_irq(struct ice_rx_ring *rx_ring, int budget)
 			continue;
 		}
 
+		xdp->data = NULL;
+
 		vlan_tci = ice_get_vlan_tci(rx_desc);
 
 		/* probably a little skewed due to removing CRC */

---
base-commit: c1c39137dcc3134010566ff29a81c93124efa539
change-id: 20261202-ice-xdp-fix-upstream-c1c25b0547bd

Best regards,
-- 
Frederick Lawler <fred@cloudflare.com>

