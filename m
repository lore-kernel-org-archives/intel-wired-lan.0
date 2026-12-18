Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5209D606A33E
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 20:30:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=KRd3iQ3b;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=FSsxlJRS
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 30EB08248C;
	Fri, 18 Dec 2026 20:30:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3yHMDl06cDCc; Fri, 18 Dec 2026 20:30:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A3B898248F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797625811;
	b=jHtXfpOO624QrhPvUKTp9D5GctN5B4AhTu+KZoSYPM4+RXLcQ2LC9L68FmTjRfFMt034
	 luLxwZohGPKTyVPsBf6hsSnJCd8rbUgTB1MMLJSnrBOYAmGmvHcfRdq0+dhxGK4GT3FNR
	 1mR4ENcyPOYA2nuxu95iKRBkzt1FNHYLzP87v5OMBZKBom7jvGr28LfEbuo4pXc0IK1mN
	 dtxVnFHJzWXt8tw6bnLBpKwMY+ZWMGb8o9nRmeFNW3DJIFdXGAcTh0g4C1D1gkMTGxqig
	 BzYB2jpD/VXOcf7UdWtaMNoYg4FEuoYVmTlZ4FFjCqezo8QVF/gUnyPTrAPvIfpjsxg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797625811;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=XLsKRBH45k9Y5GOXcq2LuU5SZN/B252WsaCs4oRzL90=;
	b=pNcaUJuBoyGgx2tUzHb/d726Y21NqIWXJaqN977N7P4lSWM43V+5Ac8Y5XxwRWoeJxCx
	 CMTbI6B9pb2M3UMVPLyeigVM2tIaGAgXpbKtoAeFefOrbjGt80vwheKLh960gu740VgpG
	 wcWeMVtpc0KVXJ4jsWAFJIS71NW+dq+rsc+WfkEMbF8pwAELMbD3MKrv6OAmZ3FfroC6c
	 04uLohpxFJtiEv80v+PKDkGmKzmjsmCTkHEJYNBSyXVFP0CcmKA1yh3OyaQdJ7yxc1kAc
	 RoLvenPtFrDcg7BMCPrSbHY0zLwIxt0QsWaFe52sq5+YwQCs1qpp88XmSFAix0PIZCQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797625811;
	bh=XLsKRBH45k9Y5GOXcq2LuU5SZN/B252WsaCs4oRzL90=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KRd3iQ3bmWnlwWFpsFmqRagZz7Vi0K0u7sEZYPw6XNp6/vWyPVu6OPDzmEhf7++W2
	 H9C7A8iTs/Taim4ffWSRCQkG93tynbDMRF0T5RYwqOnMu0oC6g6dn2gcq854PsHn2X
	 oPbxuCJ8rgHrKBIzqQ6RQTTKUnJ4wU9W2nlvl9/RAHwlzlyn/Ax276vRdQBBhOxBZe
	 SiaiVpqHh4WbMUM0o9+1jNSNKzqsGrgbo7drfwH3PRQIkmhDUuN+RLAkBbc7tEk+sV
	 5etsuyAvOHY0mypJRlo9im4+/Omadb+xGI8WtXoeVN9bAocgD9AOB61560EOeU1xAS
	 lsKIkW54G3p1A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A3B898248F;
	Fri, 18 Dec 2026 20:30:11 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id EFD2EA58
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 20:30:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D63C341117
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 20:30:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 48LWRHUR2wYs for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 20:30:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3A25F40F31
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::635"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::635; helo=mail-pl1-x635.google.com;
 envelope-from=gsmecher@t0.technology; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=t0.technology
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology
 header.a=rsa-sha256 header.s=google header.b=FSsxlJRS
Received: from mail-pl1-x635.google.com (mail-pl1-x635.google.com
 [IPv6:2607:f8b0:4864:20::635])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3A25F40F31
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 20:30:08 +0000 (UTC)
Received: by mail-pl1-x635.google.com with SMTP id
 d9443c01a7336-2f402a5e13bso13223095ad.0
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 12:30:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=t0.technology; s=google; t=1797625808; x=1798230608; darn=lists.osuosl.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XLsKRBH45k9Y5GOXcq2LuU5SZN/B252WsaCs4oRzL90=;
 b=FSsxlJRSpyNUO6Bnr6CFFyD2lbgLetlsQqMD9tVg5Zm/L3LVeqLToHYSGCcEIi0Jeo
 IwkdTgZ4YUHxPFUkAVeEsKX4nc32d9dk6OCNbjOqMirbonKMrF9CBfOZzLBVSQ6xUVL5
 Y58lWGjtYmEOGKeotUqhLCbIBDHst7O5EDTF3NfPi1OjboFN/bgUzlCmWmyuTiiRhP5N
 S+ZSKHkScH5UyqxzKlT5+782mIWkJP1l6D11qHVM8bYYA4O8DugUI2a4wVcJwawHuCrH
 EfRlITF1Z3NeFQ6C/lrbcIBSMLqwIQuGVBQq6iqPRXdDYWzoY5OY/WzJrDp7NkDF6H9V
 DznA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797625808; x=1798230608;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=XLsKRBH45k9Y5GOXcq2LuU5SZN/B252WsaCs4oRzL90=;
 b=h8M9kwQfoXnE4L0siP7cUuXSL1E4U47JGtnOZCntxdKkAV/dYdfaAn5vDZNy4R3Ctw
 6H9E/J3uo/Gg5c2v9aRWlJYIZYjcCr27XnmMA6TaSDlTvMnys763eW0XWe+emKsngy0F
 7dAj8pOeZtk52tX4KUUb4ShtnYpVtaAwlrTX3dZr95NabW/pw8Y1FsxLqR0tYvaICt5W
 EHbEic6TDzq9JEn+cZftzVGHCvxCV3KGUp+JuNsfrEU9GtO2fqpLxQ4NsDI1GkxOmDNS
 CTd02VEy54bhAiWfMAUaxDaReui4VGlLV4xmafU9RnEFs7cODWCICS7ENyxS1IL3diwX
 oUPg==
X-Forwarded-Encrypted: i=1;
 AL+hErHAUmzo+baDby5aeRwmzyG8GVS0VnZIh7Uqqc8e/X9xbWrLP/mdov/vW/E7BMfP9bZl0iOj6EsizdIr4HYWqrY=@lists.osuosl.org
X-Gm-Message-State: AB4q+uEHTVOxm5bNWgvfwuiRox9Xspw7VWL/a4tY8z7S1W35FB+R/Ek0
 aiyIoDDc1FxO6nTQYEAys0gfMSEeDJhiX0HiUCqvYbhaPJNLBvYBxCWfkDFLithSYOM=
X-Gm-Gg: AZFdTZfd4fmhxgDQAWs75LLAGBsSiTTAEaL/AeTl5wVy7Rmx0ZRFjrSOpM7Zre6bE+X
 WSJvKDAteKnV72O/uFiwB4IQ8RmvLjxt2NeXKfJVT1CZqWuGfQuoczdUBnYvCjI3Erptzgeab16
 eduT7TtyBIfRvDeEVqaxpAQ0xTe06JGggCCGXloA2bRw9MShp1ldP3VDarEm5POGvXHfaOM6dQA
 I7OmhdGCKvqHPfXjxtQC7Vye+sHVVl5ZGVMqqEFmSRUZ90BiFrmChpboM3oaogPQCGVHoiikRUz
 nE9OU1ywX6+y8XEhii/aDBcwLGX7S4fKc6PVtMDxkpXgcr4qLYeK7chlFEsgP6J/yXsueJOwYaP
 VPacm4hNB5tszpDnHG9q9vtmDnf2mVrJ4O5VzIEen8dprDurMfRtwHssxIDL2eF4MLU1nL1UetV
 0tdKgX5wWwT8OmarejTPQpW/6rpBU0brZ6DBUTVNAhPg7Ev4z18+ccSgKESA3xiJpJmttVr0HBz
 nePDkDuw3gcP0EWv+7/wcxWUJhtApQ6LAuaa+sMxERieG2fgLyBss3g/kJBYckwJj6eHZ87/YoJ
 UwWHZ2xIdQQoIL+EbcGsHDH+qzgYlyfdEiccmj209C979b3af7TBUKiygzd6W84jNa7dM7f2+Hi
 YNStoAMvQn5W81uUXHdQiwgMQ8hpXEum4NHc=
X-Received: by 2002:a17:903:3884:b0:2f1:4efb:5636 with SMTP id
 d9443c01a7336-2f54926f11cmr57116835ad.61.1797625807792; 
 Fri, 18 Dec 2026 12:30:07 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f56332eeedsm28897025ad.22.2026.12.18.12.30.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 12:30:07 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: netdev@vger.kernel.org
Cc: bpf@vger.kernel.org, Daniel Borkmann <daniel@iogearbox.net>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Martin KaFai Lau <martin.lau@linux.dev>,
 Alexei Starovoitov <ast@kernel.org>, Andrii Nakryiko <andrii@kernel.org>,
 Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Jesper Dangaard Brouer <hawk@kernel.org>,
 Magnus Karlsson <magnus.karlsson@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org,
 Joshua Washington <joshwash@google.com>,
 Harshitha Ramamurthy <hramamurthy@google.com>,
 Gerhard Engleder <gerhard@engleder-embedded.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Dima Ruinskiy <dima.ruinskiy@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Jeroen de Borst <jeroendb@google.com>,
 Kurt Kanzenbach <kurt@linutronix.de>,
 Praveen Kaligineedi <pkaligineedi@google.com>,
 Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
 MD Danish Anwar <danishanwar@ti.com>, Roger Quadros <rogerq@kernel.org>,
 Meghana Malladi <m-malladi@ti.com>, David Carlier <devnexen@gmail.com>,
 linux-arm-kernel@lists.infradead.org,
 Lorenzo Bianconi <lorenzo@kernel.org>, Ankit Garg <nktgrg@google.com>,
 Jordan Rhee <jordanrhee@google.com>,
 Philippe Schenker <philippe.schenker@impulsing.ch>
Subject: [PATCH net v3 6/9] gve: free the frame copy when XSK zero-copy XDP_TX
 fails
Date: Fri, 18 Dec 2026 13:30:00 -0700
Message-ID: <20261218202953.3275-17-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218202953.3275-11-gsmecher@t0.technology>
References: <20261218202953.3275-11-gsmecher@t0.technology>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
and releases the original. If gve_xdp_xmit_one_dqo() then fails, the
copy is leaked. Free it.

Compile-tested only.

Fixes: c1fffc5d66a7 ("gve: implement DQO RX datapath and control path for AF_XDP zero-copy")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/google/gve/gve_rx_dqo.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
index b4dbfb1ba39b0..d40aa660325ea 100644
--- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
+++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
@@ -669,6 +669,10 @@ static int gve_xdp_tx_dqo(struct gve_priv *priv, struct gve_rx_ring *rx,
 	err = gve_xdp_xmit_one_dqo(priv, tx, xdpf);
 	spin_unlock(&tx->dqo_tx.xdp_lock);
 
+	/* With zero-copy, xdpf is a copy: free it */
+	if (unlikely(err) && xdpf->mem_type == MEM_TYPE_PAGE_ORDER0)
+		xdp_return_frame(xdpf);
+
 	return err;
 }
 
-- 
2.47.3

