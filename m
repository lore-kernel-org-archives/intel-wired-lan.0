Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01BC9606A31F
	for <intel-wired-lan@archiver.kernel.org>; Wed, 30 Dec 2026 00:58:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=o4UDPfYD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DbAIKYQa
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D61A2807A8;
	Wed, 30 Dec 2026 00:58:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C_e5dUTM504b; Wed, 30 Dec 2026 00:58:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 4E113807AA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798592289;
	b=AB7wPDFrSZa/Vapq1rVgC0s8aclMHEct4qHK42s/DDCxgv8QuXU4DsYwj8VopK/qXreE
	 ej7a3+zyOHqjauVM9tuyHLkJApSXj0WSX14CNTNVBpFS9TUwBZDgCfgU9+J9rRSQi+zK0
	 flgM+twddSzJx5kbMAAKznPHcpviubLmNKQxheEToLUumqDJbaCA0+lsxU0uLWpnAoHA/
	 dcw/Ugecs4x3mgf9WZNUMrxIU8zDqWurBVlxU2nd/XeoGKvu00p4XtSBJO7Lg48VgLUpt
	 hBz2ILH8UJZi55iZHmSiuIEPp7c6M7sN3dlUFrjOS6H9uH/pojbSyQWG214z2f7aqMg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798592289;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=wYIfct4PbBK6+f6VPHR2LjSUojQo7E3T3OeoBcgQGj0=;
	b=ro2hM2luij4G46xxsnSU2QNElOnwnY7XysUIXHqqYL2XzPYRcGGwBpFJcVznYpO68VTt
	 x2amZOP8FJKSZCKUl/T1ubH+mfSFx9UfbwvLQjaHDlgXswaYM66F9l6h8j+Hc105NMcGP
	 otE5yBRR/8w/f9Bsq1Kz4nCQizSedXRwUg8dLn/KEdVBcq1h9A1YoFqqvnaEsJI0t19U6
	 kA12UAKIGzqO2aufqzK0vUtB3Az3b7CqwbTV/XzhEPBLeeyUOWqJDNbFWh1diOYdMbO6P
	 YAminuiTnDWcYH0GRRPgZ16PDdlDRtrWAIyBVr8wlyxvf5BdEMpbOds++MVrsvit5VA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798592289;
	bh=wYIfct4PbBK6+f6VPHR2LjSUojQo7E3T3OeoBcgQGj0=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=o4UDPfYD+6Cx7WcSNR3pBLmdlnKm/Dx2O+CEmBJSu75y4U25IbqFO0DTrNnodKR2H
	 P4IQAK7uxdG0hIJBE5LEz3ugZ+/GChy0+dccMGe4fnaXJBx6nypWl4FEgvW7jnCKbG
	 /utaz8orw7H4EDjOKi6XsnWwRfQakbQegfNHGISCEm9Tz2nRgtxhWDj3Q2ku5lOdK8
	 0HtNrEmkkdRS9o6hrj4Pkwjxcn7tR//EGzxlIJiP76PHUWFhhWcwmdevwdWhone3sl
	 hrHWPGIASJT/H1EprxixikS559vh+YM5MPMwQUQR7VyjHWtKxID7FmK7JO05jAEzXZ
	 40ugnNpSR6rAg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4E113807AA;
	Wed, 30 Dec 2026 00:58:09 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 95A3C2A8
 for <intel-wired-lan@lists.osuosl.org>; Tue, 29 Dec 2026 18:05:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7AA95401A1
 for <intel-wired-lan@lists.osuosl.org>; Tue, 29 Dec 2026 18:05:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AfSPs67uGIJ1 for <intel-wired-lan@lists.osuosl.org>;
 Tue, 29 Dec 2026 18:05:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 782994019E
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::436"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::436; helo=mail-wr1-x436.google.com;
 envelope-from=omermetekaya0@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=DbAIKYQa
Received: from mail-wr1-x436.google.com (mail-wr1-x436.google.com
 [IPv6:2a00:1450:4864:20::436])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 782994019E
 for <intel-wired-lan@lists.osuosl.org>; Tue, 29 Dec 2026 18:05:41 +0000 (UTC)
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-4f16b07fb09so1395004f8f.3
 for <intel-wired-lan@lists.osuosl.org>; Tue, 29 Dec 2026 10:05:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798567539; x=1799172339; darn=lists.osuosl.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=wYIfct4PbBK6+f6VPHR2LjSUojQo7E3T3OeoBcgQGj0=;
 b=DbAIKYQalP7UYZ2DTei43JwrCSX901AinGyuauocu81TtBrjCVBp2TMK1lflFBxXa6
 BMwf2/1gzvsDji0adbmPeMgiwhtgK9Ih8aU/MexhcPCzv0Za9Zw+5clj5GwM/YTYu/bI
 LP5hDQ0v+v07maGYMnip2fnRGcfcJCFraSbunESfVTLOQSuSY36Dc/q4avUOwyxzFBEo
 z+Dnc8tgquL3Uf5fJScjAvU9odmENNQ26ibg5KpRTzL3HpwOrm7OCciug+jygWa3vfxA
 qP2GyJXCFgDucCkvMWt5Gj8sOZ1aiejEneZtD8kJUjA+6g/wK6HC/2QcuE3kK7peEneF
 S1QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798567539; x=1799172339;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=wYIfct4PbBK6+f6VPHR2LjSUojQo7E3T3OeoBcgQGj0=;
 b=D7+rb81ou8yXnulUaaGU8G2zL5OsL9EftlRzgpYMlhn3lcqINXEHVsY0C0yh/tlF9/
 IocHsY3Yu8HzusVjZxApJ4NgJvzLHkU1+JKFgRcQjGUaE79gd+XiseYKLdaotTXYyFem
 wk2kZDr990mJ62wEPaFpxfveNc+ZQdE9XfjlkccDAWa9Y7mpg2+LpyMvzNMBbEm/JtFN
 3W6XGR0mqLWg6zPL3bz0gvFzMUcOKfbqrwz46SsgRqj/LAGpdIWegtxGm8EEgmJF0tCs
 WxzqQf2tkrFWxP8JwyzIuCewazFDpDbHK3YrZOpqUhkTj8jJjHTVK1nyR+lk4w5wy1W/
 Fv2Q==
X-Forwarded-Encrypted: i=1;
 AL+hErF6TGXsmaRNjvYwAvbJDD1ypbQn9RTbgFPmR95+YrXwhN2PGoXO6QUWsteL6udOjS/pKgsHfvKK7wZ0vQsrq60=@lists.osuosl.org
X-Gm-Message-State: AB4q+uHLpzeLJiKGEqAiNl0pnhkb+wzvVk3bO0zJN+Pmx4bWAnphhI16
 9COy30SzNWLK+rS0Mm0a8/IYf9WUBBo35NQrBnoMNrKDCbPlsfYi0/Wn
X-Gm-Gg: AZFdTZfUTAXkj24s0a4oaY6tptGgv09FANbPG5HWEuuRq0Kh/s2GwB7CIR10TQ/wyvp
 R0D2YgaBGa9vdTgPWvMnZyRGOarO1xrweF/enOWYS11jbpxAK0RGkseGsNOUXKIkkbz2juqD35l
 80BJx8kqymMUgtGvQnOdXjQtkGox+0VBqrkCQ6rr+f0dtIzIwMyaOwWqIV/z/POa6NVUOQf0m2N
 ZfGX3xIGtbsasgDWoAlVjjjgwLAyae1oZBU74V2CZ5E1yfRdTxecD+42ZLC5rAKLz4Y4zB4hoS4
 CMVo4KYnXa0F3ura75TvWeNOJMRZHrp9SSPVB50fqlvchwooaVKdHmUxKVZCNPkRrlWuLdrOEJg
 IeCQqaSUZmgP8oDgu5FJtrnCpqpBsy0ZTjgxvFwqD0MsGuSGe2NPf686BbEAPWiGwKDKmcVGffF
 kZYQqJ7u1Lo19Gg8JHS//ztRin1O3/A8brCurTE/Sol0tDg0HvDbq3Fj6EOQukq86MBfJRlI9TL
 bfVVPoqrzrBfntTc//f+gJl0lZwIz/C2DMZEBQ7itLPhNW4NCHTs2b9j56WB58ln6R8tpsxwLi4
 /UCeOTWF84fsdQbZ2V2NkE/Ssje04IYHVmnRUHJpxh4Hm8zU
X-Received: by 2002:a05:600c:3b8b:b0:4bd:be32:98b2 with SMTP id
 5b1f17b1804b1-4bdcf891323mr355895285e9.9.1798567539146; 
 Tue, 29 Dec 2026 10:05:39 -0800 (PST)
Received: from metepc ([46.197.184.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb4d445bdsm815619485e9.4.2026.12.29.10.05.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 10:05:38 -0800 (PST)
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
 Harshitha Ramamurthy <harshitha.ramamurthy@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 Ashish Shah <ashish.n.shah@intel.com>
Subject: [PATCH iwl-net 0/2] i40e: validate queue requests from VFs
Date: Tue, 29 Dec 2026 20:58:23 +0300
Message-ID: <20261229180318.585680-2-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 30 Dec 2026 00:58:08 +0000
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

An untrusted VF can make the PF touch queues that belong to other VFs.
Patch 1 limits queue enable and disable requests to the queues the VF
owns. Patch 2 rejects a configuration with more queue pairs than the VF
was given, which can happen with duplicate queue IDs.

Compile tested only, I do not have the hardware. Testing with two VFs, and
with ADq enabled, would be much appreciated.

  i40e: only enable and disable queues owned by the VF
  i40e: check the number of queue pairs a VF configures

