Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4675C6073405
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 18:49:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=BX2/F4MM;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=Zly5yNNt
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 21B1B60B02;
	Thu, 17 Dec 2026 18:49:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qlPMcxteOI6D; Thu, 17 Dec 2026 18:49:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 78EE560E9C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797533386;
	b=GFL63eyQr3lakGgFmeywm5oOPt2hn6QfCqUcvnhUEfmcI0QERrTdfb1Sr4ABsc8UnfHf
	 sn1/tyrv0Jif8ZPeE/PdIoLw4B7brdta2VpqQAMHeaN9J/SE6lozvZetj27Y69okba1fm
	 PJ1QfUltnpMBI1wXYzc/iwry8v/F6WEArabxwHEeGwX+srJUiQCVZY5FPYDvU4zRdfjzb
	 7CNWCuc1uT/gMvQV7H5U6lAOK2f89L0Sm8jllEx5Q/CSVAzFEFdJxQQ9wuQtZLH8Nk9Xr
	 1NcV6H5or5CLL/srgfFWKq1R59puzIj7u6S/88WGdxvNM2FcQQNdYoxmDCgYr20/OCg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797533386;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=bxjwwB2nWefuQ7ecFNYLj4C9LAPa4dTnBoZcXBK2eLk=;
	b=MU/GjRVkYOXlMev3ZK32/fC644DQmKNyMTTTGlNMa6rcv4KlkWK94FWsIL5jEDO91gbt
	 Ava5LJE2lTb7z2JAZhTwtQbvaN12Ab/F0LQ3QIm6+GD9maks4m3yLJhITgqFCtQgG4EVS
	 O1IB+7CDQwaL/qkHNgms8WxlshAQ+i/x9U9D/jHCqPGxcBItBE26v9oykBt9Lb9K9B9Hh
	 0SA8jv3KTXRSVmfbIAhjFHVhd4FfuReN3HDZRBfqg7rn6Tfvj98iurTsphiq0LXcvYiNS
	 VwJYLEW2kpTvNeeYUSCg3JqQ5jpd6lLx+QFsp1GkBvZ73cwveGFbvKBKQjBU+F7NOnA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=Zly5yNNt;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797533386;
	bh=bxjwwB2nWefuQ7ecFNYLj4C9LAPa4dTnBoZcXBK2eLk=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=BX2/F4MMO6D6SKTcDIrqncAgettL6H7e3dNFY+6wF9UQUeOYq6H0SGCZnW0p8cN30
	 DfZFRhqx9wUuhbP4Q0/CQ5UHaCaS8ZKhpyxUfLZm/mBAUPze5NJApOktJUjiC/uI++
	 PwvotcfREGZuWqapxQCgw8+BCrdxT6oNRAHO3/MvSXT6/LcY8Sm984E8+FHkOJ3lzH
	 Z8K7/5cUzItZvJ3HzujSMOYzYpGi/gHjd7xishJDultsUc1Zp0+ewaPKG11M15lX0P
	 Ng0dwfFQPl8pu+iw9219cvaa8R35U0oBwfVlMC66z5URIT4nqi6eiKZfcbs/Sgur0o
	 RHsEu7zSY7lWA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 78EE560E9C;
	Thu, 17 Dec 2026 18:49:46 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 388B31BF
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 18:49:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2A18A60B02
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 18:49:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pXve4hPwsSjM for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 18:49:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 868E56071C
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::42b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::42b; helo=mail-pf1-x42b.google.com;
 envelope-from=gsmecher@t0.technology; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=t0.technology
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology
 header.a=rsa-sha256 header.s=google header.b=Zly5yNNt
Received: from mail-pf1-x42b.google.com (mail-pf1-x42b.google.com
 [IPv6:2607:f8b0:4864:20::42b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 868E56071C
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 18:49:44 +0000 (UTC)
Received: by mail-pf1-x42b.google.com with SMTP id
 d2e1a72fcca58-8e07f81c279so856021b3a.1
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:49:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=t0.technology; s=google; t=1797533383; x=1798138183; darn=lists.osuosl.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=bxjwwB2nWefuQ7ecFNYLj4C9LAPa4dTnBoZcXBK2eLk=;
 b=Zly5yNNtwTNt43uVLDbngNmwq0S0qHQ/7r1JEYlYEQWkEC9dW/mQy4dOYytwnqEk6U
 sESisWF+S1+tgrnPIOIB302wYJqyUTjBvSLIuTAHxiNA0c/Gc2xkXgkfMipbE06Vn0iP
 3F4JEIHuFASSk++3Y5F1A5E8F6wabiOWW2hDGnclDyzvJG+wGSE1fbRUvmwZCsiLvI6g
 T+8bGUH1du2eBpAkGpj0+y0y/T1e5q1wRD8i16n+Ip6qv5gv7TWpmcowoqGv345Wt3Co
 nvY7imYGdouMeiFrhgeObSEuDpIQPbNSpB1S66upiubcvb+7F+SOAs/dN7XefJaqaNCh
 V3dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797533383; x=1798138183;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bxjwwB2nWefuQ7ecFNYLj4C9LAPa4dTnBoZcXBK2eLk=;
 b=RtbgiO6p0809rms7wTDSKIublSoAV/LVW/Pk8elCkppGI7VAu3FXpJqMzegJKTc217
 CcRK5jbqqfQMMbDKj7Vv4uPGqiPVZpWw1gxS5lPObZBTg9I8Y24AQCLK06qKwpkOmTKV
 ZNEheyOMWSPMpJqynC8BQ+kJCPw26JAfvpPi3XPsORh8BYvyGzyAq7u0mkd670ebtn4k
 DAsgTj64mQd7C3f7bq36PF14i4QLEiOyG2Bp5RJl1IysXSUt+r0YvD5Sb5cIKI15mBu7
 dxY3sDjkMgy6fRCWkHK+aX3ZlDJ8Y6dLMIv/cEwsW+vGb6/8gLjIHfIKa2xiHCx24vS8
 dfEg==
X-Gm-Message-State: AB4q+uH3UGBGOnW2yHDxZoneOjJCQzUfh/sZTeEwgXMeZK54PclQmst5
 XR9WGhwGTv2hVri6qoZDdEFPKlTWdZ+PgCYvpLG1jVfRnsA+P0siXB9Jku9nr+CH++wufykEMyy
 Tbgo63ltxGg==
X-Gm-Gg: AZFdTZftB2QaKOfdCNTqJGTU3/ID41GDPZSNy0VBbkNumlX0tyNvxg3VKAGJQYq+yGz
 HxwtwiYigoaZ18p9/Pj+y3hGGhIuVOxkfhg4LceBPQpxsX+/eNlrM1LwQXezbEl/o1ydUzeqUDW
 SK3sEqRCCUcg0XKkQCGV3oUfKoQ31ozRNgylGVbRnUWTumcunSQ9/u6JMt7A+BkW8bmiLJ2MUqh
 91y55wJ+/faPebtEeD7qOtvTqDA4oBE2F/E+KyIZ6K5ggy7QnkfF26ht71dXaikFZpAMF+XJVwB
 abJYvmPfAvrmeeEVCLd/w2WjUdhsRLm3IH9RjOxa8VDAv1wAzrieTEJfDzD/ui0T3g3CHRLxJTb
 /bxXuusUw0C2WMWYVvqAiCUfWbsLYtdAV6RiESeteidfzLvYHuVI5cufWGBENyNeHDl8k8EI9Lg
 cCjHshKumLq9xAJeexvvrSm7QoESSWa7rzBUSwh2pN1262NevuuJkz4MHUavG6OmJkwUPwicOJj
 9jOnhQhlrtlZzjA/fuNa1D2bYsHkvfEIJx7+Sg/PhEKW1sbO7S2iF0QMto1qvvS9bjjPFyjg7Le
 4biCdLFsSbjHgBbNoZlhD82J8oW+tVB8SH+AI1/UILX6UYPWJV2qQxFGaXBDtYxdJ9Q5ZgVyBUa
 5BylIvYUHkCc=
X-Received: by 2002:a05:6a00:2ea3:b0:8bd:281a:5cb0 with SMTP id
 d2e1a72fcca58-8f20f861ad3mr2366323b3a.6.1797533383515; 
 Thu, 17 Dec 2026 10:49:43 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a1b5ac1sm8805644b3a.42.2026.12.17.10.49.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 10:49:42 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Michal Kubiak <michal.kubiak@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>
Subject: [PATCH iwl-net] ice: set the Rx buffer length of AF_XDP rings
Date: Thu, 17 Dec 2026 11:49:38 -0700
Message-ID: <20261217184937.29985-2-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since the commit below, rx_buf_len is not set for a ring with an XSK pool,
and the NIC uses the value left by the page pool: 3712 bytes instead of
3456 for 4K chunks. Multi-buffer packets then use the tailroom reserved
for the shared info. Before commit 4c75f44bd87d ("xsk: Keep the shared
info of zero-copy buffers in kernel memory"), xsk_buff_add_frag()
overwrites packet data there.

With smaller chunks or with UMEM headroom, the NIC can also write past the
end of the chunk.

Tested on E810 by receiving 60 to 9014 byte frames, without and with 256
bytes of UMEM headroom.

Fixes: 3a4f419f7509 ("ice: drop page splitting and recycling")
Cc: stable@vger.kernel.org
Reported-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
AI assisted (Opus 5.5).

Independent of my other AF_XDP fixes, can be applied in any order.

 drivers/net/ethernet/intel/ice/ice_base.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_base.c b/drivers/net/ethernet/intel/ice/ice_base.c
index 3c44e112acf9..d4cf021e0fa2 100644
--- a/drivers/net/ethernet/intel/ice/ice_base.c
+++ b/drivers/net/ethernet/intel/ice/ice_base.c
@@ -673,6 +673,9 @@ static int ice_vsi_cfg_rxq(struct ice_rx_ring *ring)
 		if (ring->xsk_pool) {
 			u32 frag_size =
 				xsk_pool_get_rx_frag_step(ring->xsk_pool);
+
+			ring->rx_buf_len =
+				xsk_pool_get_rx_frame_size(ring->xsk_pool);
 			err = __xdp_rxq_info_reg(&ring->xdp_rxq, ring->netdev,
 						 ring->q_index,
 						 ring->q_vector->napi.napi_id,

base-commit: 484e57d2728ce26614e362891e2567e84245eab3
-- 
2.47.3

